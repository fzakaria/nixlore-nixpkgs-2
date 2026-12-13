From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_syncthingtray:_2.1.7_=E2=86=92_2.1.10?=
Date: Sun, 13 Dec 2026 15:10:07 +0000
Message-ID: <601889.patch.83ea26a9d1fc@nixpkgs.nixlore.dev>
In-Reply-To: <601889@nixpkgs.nixlore.dev>
References: <601889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601889/commits/83ea26a9d1fcf7ca1a183fd1a0de5445c6482afc
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncthingtray/package.nix | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sy/syncthingtray/package.nix b/pkgs/by-name/sy/syncthingtray/package.nix
index 487692da34f5..5b86aa2c997c 100644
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
@@ -28,24 +28,19 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.1.7";
+  version = "2.1.10";
   pname = "syncthingtray";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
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
@@ -69,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     # whether the test units compile. On Darwin we don't run the tests but we
     # still build them.
     cppunit
+    perl
     syncthing
   ]
   ++ lib.optionals plasmoidSupport [ kdePackages.extra-cmake-modules ];
