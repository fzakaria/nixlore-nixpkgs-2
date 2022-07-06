From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xosview2: remove spurious doCheck = false
Date: Wed, 06 Jul 2022 04:29:25 +0000
Message-ID: <180306.patch.f4b885df97aa@nixpkgs.nixlore.dev>
In-Reply-To: <180306@nixpkgs.nixlore.dev>
References: <180306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180306/commits/f4b885df97aafe36fd08637cb2d770463f1997aa
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/xosview2/default.nix | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/X11/xosview2/default.nix b/pkgs/tools/X11/xosview2/default.nix
index 771cc772d719..653698c052b4 100644
--- a/pkgs/tools/X11/xosview2/default.nix
+++ b/pkgs/tools/X11/xosview2/default.nix
@@ -1,21 +1,23 @@
-{ lib, stdenv, fetchurl, libX11 }:
+{ lib
+, stdenv
+, fetchurl
+, libX11
+}:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xosview2";
   version = "2.3.2";
 
   src = fetchurl {
-    url = "mirror://sourceforge/xosview/${pname}-${version}.tar.gz";
-    sha256 = "sha256-ex1GDBgx9Zzx5tOkZ2IRYskmBh/bUYpRTXHWRoE30vA=";
+    url = "mirror://sourceforge/xosview/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-ex1GDBgx9Zzx5tOkZ2IRYskmBh/bUYpRTXHWRoE30vA=";
   };
 
-  # The software failed to buid with this enabled; it seemed tests were not implemented
-  doCheck = false;
-
   buildInputs = [ libX11 ];
 
   meta = with lib; {
-    description = "Lightweight program that gathers information from your operating system and displays it in graphical form";
+    homepage = "http://xosview.sourceforge.net/index.html";
+    description = "Lightweight graphical operating system monitor";
     longDescription = ''
       xosview is a lightweight program that gathers information from your
       operating system and displays it in graphical form. It attempts to show
@@ -33,9 +35,8 @@ stdenv.mkDerivation rec {
       connect to it on a network, then you can popup an xosview instance and
       monitor what is going on.
     '';
-    homepage = "http://xosview.sourceforge.net/index.html";
     license = with licenses; [ gpl2 bsdOriginal ];
-    maintainers = [ maintainers.SeanZicari ];
+    maintainers = with maintainers; [ AndersonTorres ];
     platforms = platforms.all;
   };
-}
+})
