From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] npmHooks.npmConfigHook: make diagnostic match prefetch-npm-deps
Date: Mon, 19 Dec 2022 23:53:50 +0000
Message-ID: <206946.patch.1a11b0bbd8b9@nixpkgs.nixlore.dev>
In-Reply-To: <206946@nixpkgs.nixlore.dev>
References: <206946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206946/commits/1a11b0bbd8b93d66d5c6b945719c7630e269c275
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the diagnostic message for a missing package-lock.json to
match what fetchNpmDeps currently says

(cherry picked from commit 940dd58cc1ef9f2b165863865d043b0c695228f7)
---
 .../node/build-npm-package/hooks/npm-config-hook.sh             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
index 6fa6a0f940b1..a31118626877 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
+++ b/pkgs/build-support/node/build-npm-package/hooks/npm-config-hook.sh
@@ -28,7 +28,7 @@ npmConfigHook() {
       if ! [ -e "$srcLockfile" ]; then
         echo
         echo "ERROR: Missing package-lock.json from src. Expected to find it at: $srcLockfile"
-        echo "Hint: You can use the patches attribute to add a package-lock.json manually to the build."
+        echo "Hint: You can copy a vendored package-lock.json file via postPatch."
         echo
 
         exit 1
