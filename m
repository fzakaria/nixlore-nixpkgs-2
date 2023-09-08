From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhttpmock: 0.5.5 -> 0.9.0
Date: Fri, 08 Sep 2023 13:49:13 +0000
Message-ID: <254040.patch.34270debe04f@nixpkgs.nixlore.dev>
In-Reply-To: <254040@nixpkgs.nixlore.dev>
References: <254040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254040/commits/34270debe04f9df4acb787edeb84046d7b83a557
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/pwithnall/uhttpmock/-/compare/0.9.0...0.9.0

Changelog: https://gitlab.freedesktop.org/pwithnall/uhttpmock/-/blob/0.9.0/NEWS
---
 .../libraries/uhttpmock/default.nix           | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/uhttpmock/default.nix b/pkgs/development/libraries/uhttpmock/default.nix
index d22ff81c2530..08c51195b0c9 100644
--- a/pkgs/development/libraries/uhttpmock/default.nix
+++ b/pkgs/development/libraries/uhttpmock/default.nix
@@ -1,33 +1,38 @@
-{ stdenv
-, lib
+{ lib
+, stdenv
+, docbook-xsl-nons
 , fetchFromGitLab
+, glib
+, gobject-introspection
+, gtk-doc
+, libsoup_3
 , meson
 , mesonEmulatorHook
 , ninja
 , pkg-config
-, gobject-introspection
 , vala
-, gtk-doc
-, docbook-xsl-nons
-, glib
-, libsoup
 }:
 
 stdenv.mkDerivation rec {
   pname = "uhttpmock";
-  version = "0.5.5";
+  version = "0.9.0";
 
-  outputs = [ "out" "dev" "devdoc" ];
+  outputs = [
+    "out"
+    "dev"
+    "devdoc"
+  ];
 
   src = fetchFromGitLab {
     domain = "gitlab.freedesktop.org";
     owner = "pwithnall";
     repo = "uhttpmock";
     rev = version;
-    sha256 = "NuxiVVowZ8ilP9rcgapCe9OzFCpoOfZxZiSyjTeOrts=";
+    hash = "sha256-9GfFvH/rAUPIQp9ZdagTnCOE+7/xbcTTZkXTstnFZyU=";
   };
 
   strictDeps = true;
+
   nativeBuildInputs = [
     meson
     ninja
@@ -42,12 +47,13 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    libsoup
+    libsoup_3
   ];
 
   meta = with lib; {
     description = "Project for mocking web service APIs which use HTTP or HTTPS";
     homepage = "https://gitlab.freedesktop.org/pwithnall/uhttpmock/";
+    changelog = "https://gitlab.freedesktop.org/pwithnall/uhttpmock/-/blob/${version}/NEWS";
     license = licenses.lgpl21Plus;
     maintainers = with maintainers; [ ];
     platforms = platforms.linux;
