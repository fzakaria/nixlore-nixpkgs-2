From: "ALEX11BR" <49609151+ALEX11BR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Apply suggestions from code review
Date: Sat, 09 Oct 2021 17:39:07 +0000
Message-ID: <141123.patch.5164efef5eaf@nixpkgs.nixlore.dev>
In-Reply-To: <141123@nixpkgs.nixlore.dev>
References: <141123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141123/commits/5164efef5eaf60356cbaf0593cc93e099e1c0650
X-GitHub-Login: ALEX11BR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/applications/misc/themechanger/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/misc/themechanger/default.nix b/pkgs/applications/misc/themechanger/default.nix
index efcf5d64aae9..9e3c7b616490 100644
--- a/pkgs/applications/misc/themechanger/default.nix
+++ b/pkgs/applications/misc/themechanger/default.nix
@@ -12,16 +12,19 @@
 , python3Packages
 , fetchFromGitHub
 }:
+
 python3Packages.buildPythonApplication rec {
   pname = "themechanger";
   version = "0.10.0";
   format = "other";
+
   src = fetchFromGitHub {
     owner = "ALEX11BR";
     repo = "ThemeChanger";
     rev = "v${version}";
     sha256 = "1v08fypbkwsgb78xam3ij5vrlrf67nb58mv7c7d9d9f7lflb3kwl";
   };
+
   nativeBuildInputs = [
     gobject-introspection
     meson
@@ -31,18 +34,22 @@ python3Packages.buildPythonApplication rec {
     desktop-file-utils
     gtk3
   ];
+
   buildInputs = [
     glib
     gtk3
     python3
     gsettings-desktop-schemas
   ];
+
   propagatedBuildInputs = with python3Packages; [
     pygobject3
   ];
+
   postPatch = ''
     patchShebangs postinstall.py
   '';
+
   meta = with lib; {
     homepage = "https://github.com/ALEX11BR/ThemeChanger";
     description = "A theme changing utility for Linux, BSDs, and whatnots";
