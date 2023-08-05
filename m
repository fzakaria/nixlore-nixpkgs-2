From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] xrdp: enable a few more features
Date: Sat, 05 Aug 2023 01:58:40 +0000
Message-ID: <247256.patch.4e412d091c19@nixpkgs.nixlore.dev>
In-Reply-To: <247256@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256/commits/4e412d091c194f9090e54fe49946e0797f450200
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 .../applications/networking/remote/xrdp/default.nix | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
index 6c6af3c470b7..170d6072799d 100644
--- a/pkgs/applications/networking/remote/xrdp/default.nix
+++ b/pkgs/applications/networking/remote/xrdp/default.nix
@@ -16,6 +16,9 @@
 , libopus
 , nasm
 , xorg
+, lame
+, pixman
+, libjpeg_turbo
 }:
 
 let
@@ -74,10 +77,13 @@ let
 
     buildInputs = [
       fuse
+      lame
       libjpeg
+      libjpeg_turbo
       libopus
       openssl
       pam
+      pixman
       systemd
       xorg.libX11
       xorg.libXfixes
@@ -86,6 +92,8 @@ let
 
     postPatch = ''
       substituteInPlace sesman/xauth.c --replace "xauth -q" "${xorg.xauth}/bin/xauth -q"
+
+      substituteInPlace configure.ac --replace /usr/include/ ""
     '';
 
     preConfigure = ''
@@ -98,9 +106,14 @@ let
       "--enable-fuse"
       "--enable-ipv6"
       "--enable-jpeg"
+      "--enable-mp3lame"
       "--enable-opus"
       "--enable-pam-config=unix"
+      "--enable-pixman"
+      "--enable-rdpsndaudin"
       "--enable-rfxcodec"
+      "--enable-tjpeg"
+      "--enable-vsock"
     ];
 
     installFlags = [ "DESTDIR=$(out)" "prefix=" ];
