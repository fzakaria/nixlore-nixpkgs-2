From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] github/workflows/editorconfig: change messsage
Date: Sun, 02 May 2021 13:08:17 +0000
Message-ID: <121508.patch.43ca7d715a51@nixpkgs.nixlore.dev>
In-Reply-To: <121508@nixpkgs.nixlore.dev>
References: <121508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121508/commits/43ca7d715a51d17aec1221fa71f099399befb64a
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .github/workflows/editorconfig.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index abdba643cfd9..5e93fdcad48d 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -53,7 +53,7 @@ jobs:
         echo "$PR_DIFF" | jq '.' -r | grep '.nix' | xargs -rd '\n' -- nixpkgs-fmt --check
     - if: steps.nixpkgs-fmt.outcome == 'failure'
       run: |
-        echo "::error :: Hey! It looks like your changes don't agree with nixpkgs-fmt."
+        echo "::error :: Hey! It looks like your changes don't follow nixpkgs-fmt. Run nixpkgs-fmt on all .nix files to fix this check."
     - if: steps.nixpkgs-fmt.outcome == 'failure' || steps.editorconfig.outcome == 'failure'
       run: |
         exit 1
