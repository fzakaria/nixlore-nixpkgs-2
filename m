From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_065/100]_gnome.gnome-maps:_43.beta_=E2=86=92_43.rc?=
Date: Sat, 23 Jul 2022 17:39:02 +0000
Message-ID: <182618.patch.818cf570cb58@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618/commits/818cf570cb586702ae49ec6b8cf122382f9be3de
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-maps/-/compare/43.beta...43.rc

gnome.gnome-maps: 43.beta → 43.rc

https://gitlab.gnome.org/GNOME/gnome-maps/-/compare/v43.beta...v43.rc

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/desktops/gnome/apps/gnome-maps/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-maps/default.nix b/pkgs/desktops/gnome/apps/gnome-maps/default.nix
index 982f43193ad5..e2c77e73ac07 100644
--- a/pkgs/desktops/gnome/apps/gnome-maps/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-maps/default.nix
@@ -28,11 +28,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-maps";
-  version = "43.beta";
+  version = "43.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-19Nu9/GjmJ/8f2nRZ7Ya1V6FINxkjRWKP0Ya1JV97Xw=";
+    sha256 = "sha256-NBqS8OTo+lOaOggrdYXYA/4Od7byiF7ztq9zZxKSQ5k=";
   };
 
   patches = [
@@ -40,10 +40,10 @@ stdenv.mkDerivation rec {
     # https://gitlab.gnome.org/GNOME/gnome-maps/-/merge_requests/248
     (fetchpatch {
       url = "https://gitlab.gnome.org/GNOME/gnome-maps/-/merge_requests/248.patch";
-      sha256 = "TxPzDYiqvFkXeIbtIXabb8XOajlMdShaWzQGsPjweGw=";
+      sha256 = "koVpvz021b+rvauIc3kvEBdTttRSuYiPvDH/dVbs5pc=";
       postFetch = ''
         # Make the patch apply.
-        substituteInPlace "$out" --replace "version: '43.0'," "version: '43.beta',"
+        substituteInPlace "$out" --replace "version: '43.0'," "version: '43.rc',"
       '';
     })
   ];
