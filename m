From: =?utf-8?q?Domen_Ko=C5=BEar?= <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] editorconfig check: avoid channels as they might break one day
Date: Wed, 28 Apr 2021 17:59:47 +0000
Message-ID: <121063.patch.77215825ded5@nixpkgs.nixlore.dev>
In-Reply-To: <121063@nixpkgs.nixlore.dev>
References: <121063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121063/commits/77215825ded540a994c5299b016d2e2c010c3940
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/workflows/editorconfig.yml | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/.github/workflows/editorconfig.yml b/.github/workflows/editorconfig.yml
index a6e9eb8718bd..4960e9fd3d23 100644
--- a/.github/workflows/editorconfig.yml
+++ b/.github/workflows/editorconfig.yml
@@ -3,6 +3,7 @@ name: "Checking EditorConfig"
 permissions: read-all
 
 on:
+  # avoids approving first time contributors
   pull_request_target:
     branches-ignore:
       - 'release-**'
@@ -29,11 +30,11 @@ jobs:
       if: env.PR_DIFF
     - uses: cachix/install-nix-action@v13
       if: env.PR_DIFF
-    - name: install editorconfig-checker from unstable channel
-      run: |
-        nix-channel --add https://nixos.org/channels/nixpkgs-unstable
-        nix-channel --update
-        nix-env -iA nixpkgs.editorconfig-checker
+      with:
+        # nixpkgs commit is pinned so that it doesn't break
+        nix_path: nixpkgs=https://github.com/NixOS/nixpkgs/archive/f93ecc4f6bc60414d8b73dbdf615ceb6a2c604df.tar.gz
+    - name: install editorconfig-checker
+      run: nix-env -iA editorconfig-checker -f '<nixpkgs>'
       if: env.PR_DIFF
     - name: Checking EditorConfig
       if: env.PR_DIFF
