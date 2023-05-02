From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dontmerge: tracker: enable test on darwin
Date: Tue, 02 May 2023 08:56:48 +0000
Message-ID: <229437.patch.39bb52c2e85a@nixpkgs.nixlore.dev>
In-Reply-To: <229437@nixpkgs.nixlore.dev>
References: <229437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229437/commits/39bb52c2e85a9fb3bda21b31d175f7c0a9add140
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/tracker/default.nix | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
index 2da4a3a3ca78..799f08ceb12c 100644
--- a/pkgs/development/libraries/tracker/default.nix
+++ b/pkgs/development/libraries/tracker/default.nix
@@ -1,6 +1,7 @@
 { stdenv
 , lib
 , fetchurl
+, fetchpatch
 , gettext
 , meson
 , ninja
@@ -31,15 +32,23 @@
 
 stdenv.mkDerivation rec {
   pname = "tracker";
-  version = "3.5.0";
+  version = "3.5.1";
 
   outputs = [ "out" "dev" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "EylCddu7rZY0s6g5DAjm8Svr/oT2zK+3Kyewwjuo2i8=";
+    sha256 = "+XLVCse6/czxE7HrmdyuNUBGhameVb/vFvOsg7Tel00=";
   };
 
+  patches = [
+    # WIP
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/GNOME/tracker/-/commit/63ea8f1a2a603c356ad770ae7567246e7520f298.patch";
+      sha256 = "PwpTH4k5m2cO+XgpLSIyxuGWuVs4sqK5R+1gkDDOlT4=";
+    })
+  ];
+
   strictDeps = true;
 
   depsBuildBuild = [
@@ -101,11 +110,8 @@ stdenv.mkDerivation rec {
     "-Dsystemd_user_services=false"
   ];
 
-  doCheck =
-    # https://gitlab.gnome.org/GNOME/tracker/-/issues/397
-    !stdenv.isAarch64
-    # https://gitlab.gnome.org/GNOME/tracker/-/issues/398
-    && !stdenv.is32bit;
+  # https://gitlab.gnome.org/GNOME/tracker/-/issues/398
+  doCheck = !stdenv.is32bit;
 
   postPatch = ''
     chmod +x \
