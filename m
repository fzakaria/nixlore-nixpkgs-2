From: "Ryan Burns" <rtburns@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openocd: fix build with gcc 11
Date: Sat, 30 Apr 2022 00:47:54 +0000
Message-ID: <170973.patch.09c4229bd195@nixpkgs.nixlore.dev>
In-Reply-To: <170973@nixpkgs.nixlore.dev>
References: <170973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170973/commits/09c4229bd195d91630fcabbf298892f7985d93b9
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Werror should not be used when packaging
---
 pkgs/development/embedded/openocd/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/embedded/openocd/default.nix b/pkgs/development/embedded/openocd/default.nix
index 6b4fa9238946..c80f5f3dd573 100644
--- a/pkgs/development/embedded/openocd/default.nix
+++ b/pkgs/development/embedded/openocd/default.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
   ];
 
   configureFlags = [
+    "--disable-werror"
     "--enable-jtag_vpi"
     "--enable-usb_blaster_libftdi"
     (lib.enableFeature (! stdenv.isDarwin) "amtjtagaccel")
