From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] kicad.base: fixes for macOS (codesigning, python home)
Date: Tue, 02 May 2023 12:30:24 +0000
Message-ID: <229468.patch.8798d54de88a@nixpkgs.nixlore.dev>
In-Reply-To: <229468@nixpkgs.nixlore.dev>
References: <229468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229468/commits/8798d54de88a679d6225cb66c5923aed19b74597
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/kicad/base.nix        |  8 ++++++
 .../kicad/macos-disable-codesigning.patch     | 13 +++++++++
 .../kicad/macos-dont-set-python-home.patch    | 27 +++++++++++++++++++
 3 files changed, 48 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/kicad/macos-disable-codesigning.patch
 create mode 100644 pkgs/applications/science/electronics/kicad/macos-dont-set-python-home.patch

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index 5088d009c1a8..76cc8d91568a 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -75,6 +75,14 @@ stdenv.mkDerivation rec {
     # This is mostly not necessary (we handle the fixups that are actually
     # required in the `postFixup` hook below).
     ./macos-disable-bundle-fixup.patch
+
+    # An `ld-wrapper` hook takes care of codesigning for us.
+    ./macos-disable-codesigning.patch
+
+    # Because we're not copying/symlinking a python interpreter binary + libs
+    # into `KiCad.app/Contents/Frameworks/Python.framework/...` we want to avoid
+    # setting `$PYTHONHOME` to that location.
+    ./macos-dont-set-python-home.patch
   ];
 
   # tagged releases don't have "unknown"
diff --git a/pkgs/applications/science/electronics/kicad/macos-disable-codesigning.patch b/pkgs/applications/science/electronics/kicad/macos-disable-codesigning.patch
new file mode 100644
index 000000000000..cef1f0782c5d
--- /dev/null
+++ b/pkgs/applications/science/electronics/kicad/macos-disable-codesigning.patch
@@ -0,0 +1,13 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 1007d38..c945de2 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -1057,7 +1057,7 @@ if( KICAD_BUILD_I18N )
+ endif()
+ 
+ if( APPLE )
+-    set( KICAD_OSX_CODESIGN ON
++    set( KICAD_OSX_CODESIGN OFF
+             CACHE BOOL "Sign KiCad.app on macOS" FORCE )
+     set( KICAD_OSX_SIGNING_ID "-"
+             CACHE STRING "macOS Signing ID, defaults to ad-hoc" FORCE )
diff --git a/pkgs/applications/science/electronics/kicad/macos-dont-set-python-home.patch b/pkgs/applications/science/electronics/kicad/macos-dont-set-python-home.patch
new file mode 100644
index 000000000000..0721424bcd5f
--- /dev/null
+++ b/pkgs/applications/science/electronics/kicad/macos-dont-set-python-home.patch
@@ -0,0 +1,27 @@
+Ordinarily `python3` and friends are put into `Frameworks/Python.framework/...`.
+This isn't the case for the kicad macOS nixpkg and so we don't want to set
+`$PYTHONHOME`.
+
+diff --git a/scripting/python_scripting.cpp b/scripting/python_scripting.cpp
+index 3dab01d..6915d8b 100644
+--- a/scripting/python_scripting.cpp
++++ b/scripting/python_scripting.cpp
+@@ -284,13 +284,18 @@ bool SCRIPTING::scriptingSetup()
+     // set $PYTHONPATH
+     wxSetEnv( wxT( "PYTHONPATH" ), pypath );
+ 
++    // not needed! we want to let the interpreter use its default python home dir
++    //
++    // if we allow `PYTHONHOME` to be set like this modules like `encoding` are not found
++    /*
+     wxString pyhome;
+ 
+     pyhome += Pgm().GetExecutablePath() +
+               wxT( "Contents/Frameworks/Python.framework/Versions/Current" );
+ 
+     // set $PYTHONHOME
+     wxSetEnv( wxT( "PYTHONHOME" ), pyhome );
++    */
+ #else
+     wxString pypath;
+ 
