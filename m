From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] qutebrowser: patch in qtwebengine's library path
Date: Tue, 13 Apr 2021 22:13:43 +0000
Message-ID: <119376.patch.5591bb05504a@nixpkgs.nixlore.dev>
In-Reply-To: <119376@nixpkgs.nixlore.dev>
References: <119376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119376/commits/5591bb05504ae58d288278e3e452990ef54fda64
X-GitHub-Login: svrana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/qutebrowser/default.nix |  8 ++++++--
 .../qutebrowser/qtwebengine-library-path.patch  | 17 +++++++++++++++++
 2 files changed, 23 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/networking/browsers/qutebrowser/qtwebengine-library-path.patch

diff --git a/pkgs/applications/networking/browsers/qutebrowser/default.nix b/pkgs/applications/networking/browsers/qutebrowser/default.nix
index 2319afe084c6..582f95785224 100644
--- a/pkgs/applications/networking/browsers/qutebrowser/default.nix
+++ b/pkgs/applications/networking/browsers/qutebrowser/default.nix
@@ -1,5 +1,5 @@
-{ lib, fetchurl, fetchzip, python3
-, mkDerivationWith, wrapQtAppsHook, wrapGAppsHook, qtbase, glib-networking
+{ lib, fetchurl, fetchzip, python3, substituteAll
+, mkDerivationWith, wrapQtAppsHook, wrapGAppsHook, qtbase, qtwebengine, glib-networking
 , asciidoc, docbook_xml_dtd_45, docbook_xsl, libxml2
 , libxslt, gst_all_1 ? null
 , withPdfReader      ? true
@@ -69,6 +69,10 @@ in mkDerivationWith python3Packages.buildPythonApplication rec {
 
   patches = [
     ./fix-restart.patch
+    (substituteAll {
+      src = ./qtwebengine-library-path.patch;
+      qtwebengine = qtwebengine.out;
+    })
   ];
 
   dontWrapGApps = true;
diff --git a/pkgs/applications/networking/browsers/qutebrowser/qtwebengine-library-path.patch b/pkgs/applications/networking/browsers/qutebrowser/qtwebengine-library-path.patch
new file mode 100644
index 000000000000..c12a64675305
--- /dev/null
+++ b/pkgs/applications/networking/browsers/qutebrowser/qtwebengine-library-path.patch
@@ -0,0 +1,17 @@
+diff --git a/qutebrowser/misc/elf.py b/qutebrowser/misc/elf.py
+index 307d3b4ac..76df8eb88 100644
+--- a/qutebrowser/misc/elf.py
++++ b/qutebrowser/misc/elf.py
+@@ -310,11 +310,7 @@ def _parse_from_file(f: IO[bytes]) -> Versions:
+ 
+ def parse_webenginecore() -> Optional[Versions]:
+     """Parse the QtWebEngineCore library file."""
+-    if version.is_flatpak():
+-        # Flatpak has Qt in /usr/lib/x86_64-linux-gnu, but QtWebEngine in /app/lib.
+-        library_path = pathlib.Path("/app/lib")
+-    else:
+-        library_path = pathlib.Path(QLibraryInfo.location(QLibraryInfo.LibrariesPath))
++    library_path = pathlib.Path('@qtwebengine@/lib')
+ 
+     library_name = sorted(library_path.glob('libQt5WebEngineCore.so*'))
+     if not library_name:
