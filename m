From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/8]_libchamplain:_0.12.20_=E2=86=92_0.12.21?=
Date: Fri, 10 Feb 2023 20:24:12 +0000
Message-ID: <215722.patch.fdc4d9975b92@nixpkgs.nixlore.dev>
In-Reply-To: <215722@nixpkgs.nixlore.dev>
References: <215722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215722/commits/fdc4d9975b922262887e78da673ec64650367cb3
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libchamplain/-/compare/LIBCHAMPLAIN_0_12_20...0.12.21

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
(cherry picked from commit 3411da7c2f1091ab203e4bc3ae90fcd21c2f6fd9)
---
 .../libraries/libchamplain/default.nix        | 20 +++++--------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/libraries/libchamplain/default.nix b/pkgs/development/libraries/libchamplain/default.nix
index 34440d67818d..9079f3363c99 100644
--- a/pkgs/development/libraries/libchamplain/default.nix
+++ b/pkgs/development/libraries/libchamplain/default.nix
@@ -1,5 +1,4 @@
 { fetchurl
-, fetchpatch
 , lib
 , stdenv
 , meson
@@ -23,25 +22,15 @@
 
 stdenv.mkDerivation rec {
   pname = "libchamplain";
-  version = "0.12.20";
+  version = "0.12.21";
+
+  outputs = [ "out" "dev" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "0rihpb0npqpihqcdz4w03rq6xl7jdckfqskvv9diq2hkrnzv8ch2";
+    sha256 = "qRXNFyoMUpRMVXn8tGg/ioeMVxv16SglS12v78cn5ac=";
   };
 
-  patches = lib.optionals withLibsoup3 [
-    # Port to libsoup3
-    # https://gitlab.gnome.org/GNOME/libchamplain/-/merge_requests/13
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/libchamplain/-/commit/1cbaf3193c2b38e447fbc383d4c455c3dcac6db8.patch";
-      excludes = [ ".gitlab-ci.yml" ];
-      sha256 = "uk38gExnUgeUKwhDsqRU77hGWhJ+8fG5dSiV2MAWLFk=";
-    })
-  ];
-
-  outputs = [ "out" "dev" "devdoc" ];
-
   nativeBuildInputs = [
     meson
     ninja
@@ -68,6 +57,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     "-Dgtk_doc=true"
     "-Dvapi=true"
+    "-Dlibsoup3=${lib.boolToString withLibsoup3}"
   ];
 
   passthru = {
