From: "Josep Lluis Giralt D'Lacoste" <josepgiraltdlacoste@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] yabai: 3.3.10 -> 4.0.1
Date: Thu, 11 Aug 2022 14:55:38 +0000
Message-ID: <186108.patch.82e91a495128@nixpkgs.nixlore.dev>
In-Reply-To: <186108@nixpkgs.nixlore.dev>
References: <186108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186108/commits/82e91a4951284936d81a80c50da2397ba157d1d1
X-GitHub-Login: gilacost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test 2
---
 pkgs/os-specific/darwin/yabai/default.nix | 16 +---------------
 1 file changed, 1 insertion(+), 15 deletions(-)

diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
index 25a8081c0d74..b1c6fc4767d8 100644
--- a/pkgs/os-specific/darwin/yabai/default.nix
+++ b/pkgs/os-specific/darwin/yabai/default.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation rec {
 
   prePatch = ''
     substituteInPlace Makefile \
-        --replace 'xcrun clang' '/usr/bin/xcrun clang'
+        --replace 'xcrun clang' clang
   '';
 
   nativeBuildInputs = [ xxd ];
@@ -24,20 +24,6 @@ stdenv.mkDerivation rec {
     SkyLight
   ];
 
-  buildPhase = ''
-    export PATH=/usr/bin:/bin:/usr/sbin
-
-    touch /tmp/.com.apple.dt.CommandLineTools.installondemand.in-progress;
-    PROD=$(softwareupdate -l |
-           grep "\*.*Command Line" |
-           head -n 1 | awk -F"*" '{print$2}' |
-           sed -e 's/^ *//' |
-           sed 's/Label: //g' |
-           tr -d '\n')
-    softwareupdate -i "$PROD" --verbose
-    /usr/bin/make install
-  '';
-
   installPhase = ''
     mkdir -p $out/bin
     mkdir -p $out/share/man/man1/
