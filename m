From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] android-file-transfer: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 19:50:44 +0000
Message-ID: <601503.patch.56d1e296634e@nixpkgs.nixlore.dev>
In-Reply-To: <601503@nixpkgs.nixlore.dev>
References: <601503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601503/commits/56d1e296634e61028da5fe841062fd60b7c17846
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-file-transfer/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/android-file-transfer/package.nix b/pkgs/by-name/an/android-file-transfer/package.nix
index 231dce2fa51f..64fa89849b2e 100644
--- a/pkgs/by-name/an/android-file-transfer/package.nix
+++ b/pkgs/by-name/an/android-file-transfer/package.nix
@@ -22,9 +22,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [ ./darwin-dont-vendor-dependencies.patch ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     cmake
-    readline
     pkg-config
     qt6.wrapQtAppsHook
   ];
@@ -33,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     fuse3
     qt6.qtbase
     qt6.qttools
+    readline
   ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
