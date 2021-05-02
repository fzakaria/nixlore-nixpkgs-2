From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] github/workflows/editorconfig: use current repo instead of hardcoding nixos/nixpkgs
Date: Sun, 02 May 2021 13:08:15 +0000
Message-ID: <121508.patch.ea0bab8a97c4@nixpkgs.nixlore.dev>
In-Reply-To: <121508@nixpkgs.nixlore.dev>
References: <121508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121508/commits/ea0bab8a97c4a66fa1c58b410bb52108caf55c34
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Helps when hacking on this workflow in a fork
---
 .github/workflows/editorconfig.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index 4960e9fd3d23..6674772e876f 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -19,7 +19,7 @@ jobs:
       run: |
         echo 'PR_DIFF<<EOF' >> $GITHUB_ENV
         gh api \
-          repos/NixOS/nixpkgs/pulls/${{github.event.number}}/files --paginate \
+          repos/${{github.repository}}/pulls/${{github.event.number}}/files --paginate \
           | jq '.[] | select(.status != "removed") | .filename' \
           >> $GITHUB_ENV
         echo 'EOF' >> $GITHUB_ENV
