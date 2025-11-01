#!/bin/bash

# Script to push to GitHub with proper authentication
# This will prompt you for your GitHub Personal Access Token

cd "$(dirname "$0")"

echo "Attempting to push to GitHub..."
echo "When prompted for password, enter your GitHub Personal Access Token"
echo "(not your GitHub password)"
echo ""

# Try to push
git push -u origin main

if [ $? -eq 0 ]; then
    echo ""
    echo "✅ Successfully pushed to GitHub!"
else
    echo ""
    echo "❌ Push failed. Please make sure:"
    echo "   1. You have a Personal Access Token (create at: https://github.com/settings/tokens)"
    echo "   2. The token has 'repo' scope enabled"
    echo "   3. You enter the token as the password when prompted"
fi

