From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/99] xf86_input_wacom: also fix xorg-wacom.pc
Date: Sat, 17 Jul 2021 05:40:40 +0000
Message-ID: <130425.patch.d7427b0d8bfc@nixpkgs.nixlore.dev>
In-Reply-To: <130425@nixpkgs.nixlore.dev>
References: <130425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130425/commits/d7427b0d8bfc52f898798f6cbfb0c3b13d43917f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't notice that $(out) wouldn't get expanded there,
and that naturally caused issues for reverse dependencies.
---
 pkgs/os-specific/linux/xf86-input-wacom/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/xf86-input-wacom/default.nix b/pkgs/os-specific/linux/xf86-input-wacom/default.nix
index 5f4434c0a6b2..4ebc4ed76638 100644
--- a/pkgs/os-specific/linux/xf86-input-wacom/default.nix
+++ b/pkgs/os-specific/linux/xf86-input-wacom/default.nix
@@ -46,9 +46,9 @@ stdenv.mkDerivation rec {
   ];
 
   configureFlags = [
-    "--with-xorg-module-dir=$(out)/lib/xorg/modules"
-    "--with-sdkdir=$(out)/include/xorg"
-    "--with-xorg-conf-dir=$(out)/share/X11/xorg.conf.d"
+    "--with-xorg-module-dir=${placeholder "out"}/lib/xorg/modules"
+    "--with-sdkdir=${placeholder "out"}/include/xorg"
+    "--with-xorg-conf-dir=${placeholder "out"}/share/X11/xorg.conf.d"
   ];
 
   meta = with lib; {
