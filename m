From: "Krzysztof Nazarewski" <3494992+nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtimelog: fix and update to latest master
Date: Mon, 24 Oct 2022 13:15:54 +0000
Message-ID: <197545.patch.09a27f5647e4@nixpkgs.nixlore.dev>
In-Reply-To: <197545@nixpkgs.nixlore.dev>
References: <197545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197545/commits/09a27f5647e44ad18d94dd82c2e93af2511e7d43
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it was not working before, exiting with:
```
Typelib files for Gtk-3.0 are not available.

If you're on Ubuntu or another Debian-like distribution, please install
them with

    sudo apt install gir1.2-gtk-3.0
```
---
 .../python-modules/gtimelog/default.nix       | 62 ++++++++++++++-----
 1 file changed, 48 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/gtimelog/default.nix b/pkgs/development/python-modules/gtimelog/default.nix
index 532481fbeeba..1defb11961d7 100644
--- a/pkgs/development/python-modules/gtimelog/default.nix
+++ b/pkgs/development/python-modules/gtimelog/default.nix
@@ -1,27 +1,43 @@
-{ lib, fetchFromGitHub, makeWrapper
-, glibcLocales, gobject-introspection, gtk3, libsoup, libsecret
-, buildPythonPackage, python
-, pygobject3, freezegun, mock
+{ lib
+, fetchFromGitHub
+, makeWrapper
+, python
+, buildPythonPackage
+, atk
+, gdk-pixbuf
+, glibcLocales
+, glib-networking
+, gobject-introspection
+, gtk3
+, harfbuzz
+, libsecret
+, libsoup
+, pango
 }:
-
 buildPythonPackage rec {
   pname = "gtimelog";
-  version = "unstable-2020-05-16";
+  version = "unstable-2022-10-28";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = "80682ddbf9e0d68b8c67257289784f3b49b543d8";
-    sha256 = "0qv2kv7vc3qqlzxsisgg31cmrkkqgnmxspbj10c5fhdmwzzwi0i9";
+    rev = "73d2228cea7e500858075a139fd321b1ccbae0d1";
+    sha256 = "sha256-g6gU95uvBhBbB4b1McE2LuVPDCjdmmhBX3lVyCY96zA=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [
-    glibcLocales gobject-introspection gtk3 libsoup libsecret
+    glibcLocales
+    gobject-introspection
+    gtk3
+    libsoup
+    libsecret
   ];
 
-  propagatedBuildInputs = [
-    pygobject3 freezegun mock
+  propagatedBuildInputs = with python.pkgs; [
+    pygobject3
+    freezegun
+    mock
   ];
 
   checkPhase = ''
@@ -31,6 +47,26 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "gtimelog" ];
 
+  # found this fix at Matrix
+  # see https://matrix.to/#/!KqkRjyTEzAGRiZFBYT:nixos.org/$reRwjXiP3c4q9-z3wnnnBF9Q5KYGi9w3DxeQLhEJhnI?via=nixos.org&via=matrix.org&via=tchncs.de
+  # resolves runtime error: Typelib files for Gtk-3.0 are not available.
+  makeWrapperArgs = [
+    "--set GI_TYPELIB_PATH ${lib.makeSearchPathOutput "lib"
+      "lib/girepository-1.0" ([
+        gtk3
+        libsoup
+        libsecret
+        pango
+        harfbuzz
+        gdk-pixbuf
+        atk
+      ])}"
+    "--set GIO_MODULE_DIR ${lib.makeSearchPathOutput "out"
+      "lib/gio/modules" ([
+        glib-networking
+      ])}"
+  ];
+
   preFixup = ''
     wrapProgram $out/bin/gtimelog \
       --prefix GI_TYPELIB_PATH : "$GI_TYPELIB_PATH" \
@@ -42,18 +78,16 @@ buildPythonPackage rec {
     longDescription = ''
       GTimeLog is a small time tracking application for GNOME.
       It's main goal is to be as unintrusive as possible.
-
       To run gtimelog successfully on a system that does not have full GNOME 3
       installed, the following NixOS options should be set:
       - programs.dconf.enable = true;
       - services.gnome.gnome-keyring.enable = true;
-
       In addition, the following packages should be added to the environment:
       - gnome.adwaita-icon-theme
       - gnome.dconf
     '';
     homepage = "https://gtimelog.org/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ oxzi ];
+    maintainers = with maintainers; [ oxzi nazarewk ];
   };
 }
