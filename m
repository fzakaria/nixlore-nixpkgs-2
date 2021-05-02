From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] github/workflows/editorconfig: add check for nixpkgs-fmt
Date: Sun, 02 May 2021 13:08:16 +0000
Message-ID: <121508.patch.68c63375faaa@nixpkgs.nixlore.dev>
In-Reply-To: <121508@nixpkgs.nixlore.dev>
References: <121508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121508/commits/68c63375faaafdb538c3421a2318046349e1f688
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 23 ++++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index 6674772e876f..abdba643cfd9 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -1,4 +1,4 @@
-name: "Checking EditorConfig"
+name: "Checking EditorConfig and nixpkgs-fmt"
 
 permissions: read-all
 
@@ -33,14 +33,27 @@ jobs:
       with:
         # nixpkgs commit is pinned so that it doesn't break
         nix_path: nixpkgs=https://github.com/NixOS/nixpkgs/archive/f93ecc4f6bc60414d8b73dbdf615ceb6a2c604df.tar.gz
-    - name: install editorconfig-checker
-      run: nix-env -iA editorconfig-checker -f '<nixpkgs>'
+    - name: install editorconfig-checker and nixpkgs-fmt
+      run: nix-env -iA editorconfig-checker -A nixpkgs-fmt -f '<nixpkgs>'
       if: env.PR_DIFF
     - name: Checking EditorConfig
+      id: editorconfig
+      continue-on-error: true
       if: env.PR_DIFF
       run: |
         echo "$PR_DIFF" | xargs editorconfig-checker -disable-indent-size
-    - if: ${{ failure() }}
+    - if: steps.editorconfig.outcome == 'failure'
       run: |
         echo "::error :: Hey! It looks like your changes don't follow our editorconfig settings. Read https://editorconfig.org/#download to configure your editor so you never see this error again."
-
+    - name: Checking nixpkgs-fmt
+      id: nixpkgs-fmt
+      continue-on-error: true
+      if: env.PR_DIFF
+      run: |
+        echo "$PR_DIFF" | jq '.' -r | grep '.nix' | xargs -rd '\n' -- nixpkgs-fmt --check
+    - if: steps.nixpkgs-fmt.outcome == 'failure'
+      run: |
+        echo "::error :: Hey! It looks like your changes don't agree with nixpkgs-fmt."
+    - if: steps.nixpkgs-fmt.outcome == 'failure' || steps.editorconfig.outcome == 'failure'
+      run: |
+        exit 1
