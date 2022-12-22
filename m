From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] npmHooks.npmConfigHook: make diagnostic match prefetch-npm-deps
Date: Thu, 22 Dec 2022 15:12:54 +0000
Message-ID: <207274.patch.669f0193790f@nixpkgs.nixlore.dev>
In-Reply-To: <207274@nixpkgs.nixlore.dev>
References: <207274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207274/commits/669f0193790fe08dd1f974fbf331fd0dda31f708
X-GitHub-Login: dritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates the diagnostic message for a missing package-lock.json to
match what fetchNpmDeps currently says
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
