From: "jfvillablanca" <31008330+jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnote: 44.1 -> 45.0
Date: Sun, 08 Oct 2023 03:58:33 +0000
Message-ID: <259685.patch.f96a3e7e4f39@nixpkgs.nixlore.dev>
In-Reply-To: <259685@nixpkgs.nixlore.dev>
References: <259685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259685/commits/f96a3e7e4f39206c7ad71d9e3273d3965ac6da86
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/gnote/default.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/office/gnote/default.nix b/pkgs/applications/office/gnote/default.nix
index 7caa8d2d5395..c29c283cd905 100644
--- a/pkgs/applications/office/gnote/default.nix
+++ b/pkgs/applications/office/gnote/default.nix
@@ -1,10 +1,12 @@
 { lib
 , stdenv
 , fetchurl
+, cmake
 , desktop-file-utils
 , gettext
+, glibmm_2_68
 , gspell
-, gtkmm3
+, gtkmm4
 , itstool
 , libsecret
 , libuuid
@@ -19,16 +21,16 @@
 
 stdenv.mkDerivation rec {
   pname = "gnote";
-  version = "44.1";
+  version = "45.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    hash = "sha256-aWelUGgiMguuGcHrC8dFFmRPnp61TtwslCU+rhDHYE0=";
+    hash = "sha256-XRb9h9FA7HL7s1ewVp2u+4Io4HgUcBVG5r3mVyGTwko=";
   };
 
   buildInputs = [
     gspell
-    gtkmm3
+    gtkmm4
     libsecret
     libuuid
     libxml2
@@ -41,6 +43,8 @@ stdenv.mkDerivation rec {
     itstool
     meson
     ninja
+    cmake
+    glibmm_2_68
     pkg-config
     wrapGAppsHook
   ];
