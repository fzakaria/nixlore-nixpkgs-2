From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <musfay@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/77] bootiso: add missing dependencies
Date: Mon, 14 Jun 2021 18:18:42 +0000
Message-ID: <126862.patch.fb754bad11af@nixpkgs.nixlore.dev>
In-Reply-To: <126862@nixpkgs.nixlore.dev>
References: <126862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126862/commits/fb754bad11af1cf985f68af6070082a7af636f28
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/cd-dvd/bootiso/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/cd-dvd/bootiso/default.nix b/pkgs/tools/cd-dvd/bootiso/default.nix
index e6a902488599..5acb901a5494 100644
--- a/pkgs/tools/cd-dvd/bootiso/default.nix
+++ b/pkgs/tools/cd-dvd/bootiso/default.nix
@@ -5,6 +5,8 @@
 , makeWrapper
 , bc
 , jq
+, coreutils
+, util-linux
 , wimlib
 , file
 , syslinux
@@ -26,15 +28,12 @@ stdenvNoCC.mkDerivation rec {
   strictDeps = true;
   buildInputs = [ bash ];
   nativeBuildInputs = [ makeWrapper ];
-  postPatch = ''
-    patchShebangs --host bootiso
-  '';
 
   makeFlags = [ "prefix=${placeholder "out"}" ];
 
   postInstall = ''
     wrapProgram $out/bin/bootiso \
-      --prefix PATH : ${lib.makeBinPath [ bc jq wimlib file syslinux gnugrep busybox ]} \
+      --prefix PATH : ${lib.makeBinPath [ bc jq coreutils util-linux wimlib file syslinux gnugrep busybox ]} \
       --prefix BOOTISO_SYSLINUX_LIB_ROOT : ${syslinux}/share/syslinux
   '';
 
