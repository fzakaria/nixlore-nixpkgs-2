From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_librsvg:_2.55.0_=E2=86=92_2.55.1?=
Date: Thu, 08 Sep 2022 00:13:38 +0000
Message-ID: <190220.patch.f951fed4745d@nixpkgs.nixlore.dev>
In-Reply-To: <190220@nixpkgs.nixlore.dev>
References: <190220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190220/commits/f951fed4745d729b2b585db91a3588c87179586d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now following the new GNOME version policy (no more odd-unstable).

https://gitlab.gnome.org/GNOME/librsvg/-/compare/2.55.0...2.55.1

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/libraries/librsvg/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index 0d3d5a2a1eb5..1d2954eb74fc 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -30,7 +30,7 @@
 
 stdenv.mkDerivation rec {
   pname = "librsvg";
-  version = "2.55.0";
+  version = "2.55.1";
 
   outputs = [ "out" "dev" ] ++ lib.optionals withIntrospection [
     "devdoc"
@@ -38,13 +38,13 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "bmJsVk41S82MOEuQ+OTzCzA6+mweDLXMVroUkAxdtzA=";
+    sha256 = "a69IqdOlb9E7v7ufH3Z1myQLcKH6Ig/SOEdNZqkm+Yw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    hash = "sha256-tvfdRGyrEkEh6sb69f0ugfzR2bgGdWa05pSyovpXAF8=";
+    hash = "sha256-nRmOB9Jo+mmB0+wXrQvoII4e0ucV7bNCDeuk6CbcPdk=";
     # TODO: move this to fetchCargoTarball
     dontConfigure = true;
   };
@@ -138,7 +138,6 @@ stdenv.mkDerivation rec {
       let
         updateSource = gnome.updateScript {
           packageName = "librsvg";
-          versionPolicy = "odd-unstable";
         };
 
         updateLockfile = {
