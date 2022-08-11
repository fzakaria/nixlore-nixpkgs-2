From: "Josep Lluis Giralt D'Lacoste" <josepgiraltdlacoste@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] yabai: 3.3.10 -> 4.0.1
Date: Thu, 11 Aug 2022 14:55:37 +0000
Message-ID: <186108.patch.ed1d48dda152@nixpkgs.nixlore.dev>
In-Reply-To: <186108@nixpkgs.nixlore.dev>
References: <186108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186108/commits/ed1d48dda1524b807fe4b861dc3c18c295ba32b9
X-GitHub-Login: gilacost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/yabai/default.nix | 24 ++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index 5a3daed9fff8..25a8081c0d74 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -1,16 +1,20 @@
 { lib, stdenv, fetchFromGitHub, darwin, xxd }:
-
 stdenv.mkDerivation rec {
   pname = "yabai";
-  version = "3.3.10";
+  version = "4.0.1";
 
   src = fetchFromGitHub {
     owner = "koekeishiya";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-8O6//T894C32Pba3F2Z84Z6VWeCXlwml3xsXoIZGqL0=";
+    sha256 = "10n67xwhifl0gij1hdqr00ncmkq2j7pa9m10p6ishqfmxy1wqp0z";
   };
 
+  prePatch = ''
+    substituteInPlace Makefile \
+        --replace 'xcrun clang' '/usr/bin/xcrun clang'
+  '';
+
   nativeBuildInputs = [ xxd ];
 
   buildInputs = with darwin.apple_sdk.frameworks; [
@@ -20,6 +24,20 @@ stdenv.mkDerivation rec {
     SkyLight
   ];
 
+  buildPhase = ''
+    export PATH=/usr/bin:/bin:/usr/sbin
+
+    touch /tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress;
+    PROD=$(softwareupdate -l |
+           grep "\*.*Command Line" |
+           head -n 1 | awk -F"*" '{print$2}' |
+           sed -e 's/^ *//' |
+           sed 's/Label: //g' |
+           tr -d '\n')
+    softwareupdate -i "$PROD" --verbose
+    /usr/bin/make install
+  '';
+
   installPhase = ''
     mkdir -p $out/bin
     mkdir -p $out/share/man/man1/
