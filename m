From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_syncthingtray:_2.1.7_=E2=86=92_2.1.10?=
Date: Sun, 13 Dec 2026 15:10:07 +0000
Message-ID: <601889.patch.e55924cd8a63@nixpkgs.nixlore.dev>
In-Reply-To: <601889@nixpkgs.nixlore.dev>
References: <601889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601889/commits/e55924cd8a6336c8fb86c8ca7747160c34741ee4
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncthingtray/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
index 9bf55d64d439..9cf7500ea664 100644
--- a/pkgs/by-name/sy/syncthingtray/package.nix
+++ b/pkgs/by-name/sy/syncthingtray/package.nix
@@ -2,13 +2,13 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   kdePackages,
   cpp-utilities,
   boost,
   cmake,
   iconv,
   cppunit,
+  perl,
   syncthing,
   xdg-utils,
   webviewSupport ? true,
@@ -28,24 +28,16 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.1.7";
+  version = "2.1.10";
   pname = "syncthingtray";
 
   src = fetchFromGitHub {
     owner = "Martchus";
     repo = "syncthingtray";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7yKK27EIzCwuKMPUmv9ekVSrexvKgFQOA3LlrP/9+w4=";
+    hash = "sha256-B+3d16gstznmogsnw4LLuRE/XkpD12u3Te+LQEhU1tg=";
   };
 
-  patches = [
-    # https://github.com/Martchus/syncthingtray/issues/463
-    (fetchpatch {
-      url = "https://github.com/Martchus/syncthingtray/commit/cf2aa323f935041a55a8852a19a63968c832f517.patch";
-      hash = "sha256-nE7+RB0Wk6NirljqaCSNPXBxmAvPLMBOzyT+Rl7OkBw=";
-    })
-  ];
-
   buildInputs = [
     kdePackages.qtbase
     kdePackages.qtsvg
@@ -68,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.wrapQtAppsHook
     cmake
     kdePackages.qttools
+    perl
     syncthing # Server started by the tests
   ]
   ++ lib.optionals plasmoidSupport [ kdePackages.extra-cmake-modules ];
