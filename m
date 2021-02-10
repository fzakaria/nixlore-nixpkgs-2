From: "Ivan Babrou" <github@ivan.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] json-glib: fix build issue on clang 11
Date: Wed, 10 Feb 2021 05:09:28 +0000
Message-ID: <112615.patch.8b31cb4e70b1@nixpkgs.nixlore.dev>
In-Reply-To: <112615@nixpkgs.nixlore.dev>
References: <112615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112615/commits/8b31cb4e70b13fdf645a02e60b932a089c43328a
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade for the latest version is non-trivial, but lifting this
one patch really helps with #105026.
---
 pkgs/development/libraries/json-glib/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/json-glib/default.nix b/pkgs/development/libraries/json-glib/default.nix
index a820d947b7f8..3c21154759af 100644
--- a/pkgs/development/libraries/json-glib/default.nix
+++ b/pkgs/development/libraries/json-glib/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchurl, glib, meson, ninja, pkg-config, gettext
+{ lib, stdenv, fetchurl, fetchpatch, glib, meson, ninja, pkg-config, gettext
 , gobject-introspection, fixDarwinDylibNames, gnome3
 }:
 
@@ -13,6 +13,14 @@ in stdenv.mkDerivation rec {
     sha256 = "0ixwyis47v5bkx6h8a1iqlw3638cxcv57ivxv4gw2gaig51my33j";
   };
 
+  patches = [
+    (fetchpatch {
+      # included in next release (> 1.4.4)
+      url = "https://github.com/GNOME/json-glib/commit/8c5fabe962b7337066dac7a697d23fce257a5d64.patch";
+      sha256 = "0y6jwvb52i8q0hpp58lx49nj59ii59rs980ib8i3v2nmjz9qfy34";
+    })
+  ];
+
   propagatedBuildInputs = [ glib ];
   nativeBuildInputs = [ meson ninja pkg-config gettext gobject-introspection glib ]
     ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
