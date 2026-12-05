From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] blackmagic: 2.0.0 -> 2.1.0
Date: Sat, 05 Dec 2026 21:13:09 +0000
Message-ID: <598105.patch.19ab0067720f@nixpkgs.nixlore.dev>
In-Reply-To: <598105@nixpkgs.nixlore.dev>
References: <598105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598105/commits/19ab0067720f134972b2d6755eecd53635a6720c
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blackmagic/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bl/blackmagic/package.nix b/pkgs/by-name/bl/blackmagic/package.nix
index d62db007d108..16548d8511d9 100644
--- a/pkgs/by-name/bl/blackmagic/package.nix
+++ b/pkgs/by-name/bl/blackmagic/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromCodeberg,
   fetchFromGitHub,
-  gcc-arm-embedded-13,
+  gcc-arm-embedded,
   pkg-config,
   meson,
   ninja,
@@ -18,8 +18,8 @@ let
   libopencm3Src = fetchFromCodeberg {
     owner = "blackmagic-debug";
     repo = "libopencm3";
-    rev = "8a96a9d95a8e5c187a53652540b25a8f4d73a432";
-    hash = "sha256-PylP95hpPeg3rqfelHW9qz+pi/qOP60RfvkurxbkWDs=";
+    rev = "ca9de1f3e13976f94e7fa7fb69cf31d6d73b0589";
+    hash = "sha256-36LOecpBNWBJmBFvCE7yDzrFNFinYBCynK6fN+GOHjY=";
   };
 
   ctxlinkWinc1500Src = fetchFromGitHub {
@@ -31,7 +31,7 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "blackmagic";
-  version = "2.0.0";
+  version = "2.1.0";
   # `git describe --always`
   firmwareVersion = "v${version}";
 
@@ -39,11 +39,11 @@ stdenv.mkDerivation rec {
     owner = "blackmagic-debug";
     repo = "blackmagic";
     rev = firmwareVersion;
-    hash = "sha256-JbPeN0seSkxV2uZ8BvsvjDUBMOyJu2BxqMgNkhLOiFI=";
+    hash = "sha256-8wzwQma4A86AMHfrY+gOpN1itiwgvfpLaDYc3hY203s=";
   };
 
   nativeBuildInputs = [
-    gcc-arm-embedded-13 # fails to build with 14
+    gcc-arm-embedded
     pkg-config
     meson
     ninja
