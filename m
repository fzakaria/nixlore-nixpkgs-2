From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] kicad.base: handle bundle fixups manually on macOS
Date: Tue, 02 May 2023 12:30:23 +0000
Message-ID: <229468.patch.9c11e6a84cf3@nixpkgs.nixlore.dev>
In-Reply-To: <229468@nixpkgs.nixlore.dev>
References: <229468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229468/commits/9c11e6a84cf3a963293eb8e3630b874cb7eb5234
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

KiCad ~7 added these changes to support Apple Silicon. As detailed
within, `fixup_bundle` fails for us because it runs `otool` on paths
that do not exist and `IGNORE_ITEMS` does not seem to let us opt out of
this.

This is suboptimal (we'll need to keep our fixups in sync with those in
the KiCad build and missing fixups don't always manifest as loud startup
errors –– some only trigger when loading a plugin, etc.) but it _does_
work.
---
 .../science/electronics/kicad/base.nix        |  42 ++++
 .../kicad/macos-disable-bundle-fixup.patch    | 187 ++++++++++++++++++
 2 files changed, 229 insertions(+)
 create mode 100644 pkgs/applications/science/electronics/kicad/macos-disable-bundle-fixup.patch

diff --git a/pkgs/applications/science/electronics/kicad/base.nix b/pkgs/applications/science/electronics/kicad/base.nix
index 1b0bdc3ae49c..5088d009c1a8 100644
--- a/pkgs/applications/science/electronics/kicad/base.nix
+++ b/pkgs/applications/science/electronics/kicad/base.nix
@@ -69,6 +69,12 @@ stdenv.mkDerivation rec {
   patches = [
     # upstream issue 12941 (attempted to upstream, but appreciably unacceptable)
     ./writable.patch
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # See the comment below.
+    #
+    # This is mostly not necessary (we handle the fixups that are actually
+    # required in the `postFixup` hook below).
+    ./macos-disable-bundle-fixup.patch
   ];
 
   # tagged releases don't have "unknown"
@@ -79,6 +85,42 @@ stdenv.mkDerivation rec {
       --replace "unknown" "${builtins.substring 0 10 src.rev}"
   '';
 
+  # Normally `fixup_bundle` would take care of this however we patch out the
+  # calls to `fixup_bundle` because CMake seems to runs `otool -l` on every
+  # dylib dep prior to consulting `IGNORE_ITEMS` (unclear).
+  #
+  # This is problematic for us because deps like `/usr/lib/libSystem.B.dylib`
+  # don't actually exist on the file system and are instead provided by the dyld
+  # cache. Calls to `dlopen`, etc with such paths are rerouted by `otool` does
+  # not seem to be aware of this.
+  #
+  # So, we handle patching the dylib paths ourselves. Currently only the plugins
+  # end up having paths relative to the build dir. (though we should probably do
+  # something more robust here or scan the rpaths of all the binaries...)
+
+  # `cmake` rewrites the realpath of `/tmp` (i.e. `/private/tmp` on macOS
+  # builders) to `/tmp` which means we can't just use `pwd` or `NIX_BUILD_TOP`
+  # here:
+  #  - https://github.com/Kitware/CMake/blob/3f3c3d3e71f5aa4840932a96cd9ab90cf22cc9d3/Source/kwsys/SystemTools.cxx#L4926-L4927C7
+  #
+  # So, we ask `otool` for the current path of this dylib.
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    for lib in $out/KiCad.app/Contents/Plugins/**/*.so $out/KiCad.app/Contents/Plugins/*.kiface; do
+      buildLibkicad3dsgPath="$(${stdenv.cc.targetPrefix}otool -L $lib \
+        | grep build/kicad/KiCad.app/Contents/Frameworks/libkicad_3dsg \
+        | cut -d'(' -f1 \
+        | xargs
+      )" || :
+
+      if [[ -n "''${buildLibkicad3dsgPath:+x}" ]]; then
+        ${stdenv.cc.targetPrefix}install_name_tool \
+          -change "''${buildLibkicad3dsgPath}" \
+          $out/KiCad.app/Contents/Frameworks/libkicad_3dsg.dylib \
+          $lib
+      fi
+    done
+  '';
+
   makeFlags = optionals (debug) [ "CFLAGS+=-Og" "CFLAGS+=-ggdb" ];
 
   # some ngspice tests attempt to write to $HOME/.cache/
diff --git a/pkgs/applications/science/electronics/kicad/macos-disable-bundle-fixup.patch b/pkgs/applications/science/electronics/kicad/macos-disable-bundle-fixup.patch
new file mode 100644
index 000000000000..86717064a605
--- /dev/null
+++ b/pkgs/applications/science/electronics/kicad/macos-disable-bundle-fixup.patch
@@ -0,0 +1,187 @@
+diff --git a/bitmap2component/CMakeLists.txt b/bitmap2component/CMakeLists.txt
+index c766530..4fbd162 100644
+--- a/bitmap2component/CMakeLists.txt
++++ b/bitmap2component/CMakeLists.txt
+@@ -68,18 +68,6 @@ if( APPLE )
+         DESTINATION ${KICAD_BIN}
+         COMPONENT binary
+         )
+-    install( CODE "
+-        # override default embedded path settings
+-        ${OSX_BUNDLE_OVERRIDE_PATHS}
+-
+-        # do all the work
+-        include( BundleUtilities )
+-        fixup_bundle( ${KICAD_BIN}/bitmap2component.app/Contents/MacOS/bitmap2component
+-            \"\"
+-            \"${PYTHON_FRAMEWORK}\"
+-            )
+-        " COMPONENT Runtime
+-        )
+ else()
+     install( TARGETS bitmap2component
+         DESTINATION ${KICAD_BIN}
+diff --git a/eeschema/CMakeLists.txt b/eeschema/CMakeLists.txt
+index 92fcfd1..269acf8 100644
+--- a/eeschema/CMakeLists.txt
++++ b/eeschema/CMakeLists.txt
+@@ -548,19 +548,6 @@ if( APPLE )
+         COMPONENT binary
+         )
+ 
+-    install( CODE "
+-            # override default embedded path settings
+-            ${OSX_BUNDLE_OVERRIDE_PATHS}
+-
+-            # do all the work
+-            include( BundleUtilities )
+-            fixup_bundle( ${KICAD_BIN}/eeschema.app/Contents/MacOS/eeschema
+-                \"\"
+-                \"${PYTHON_FRAMEWORK}\"
+-                )
+-            " COMPONENT Runtime
+-        )
+-
+     if( KICAD_SPICE )
+         # bundle libngspice and codemodels
+         get_filename_component( ABS_LIBNGSPICE ${NGSPICE_LIBRARY} ABSOLUTE )
+diff --git a/gerbview/CMakeLists.txt b/gerbview/CMakeLists.txt
+index b56d471..0715228 100644
+--- a/gerbview/CMakeLists.txt
++++ b/gerbview/CMakeLists.txt
+@@ -188,18 +188,6 @@ if( APPLE )
+         DESTINATION ${KICAD_BIN}
+         COMPONENT binary
+         )
+-    install( CODE "
+-            # override default embedded path settings
+-            ${OSX_BUNDLE_OVERRIDE_PATHS}
+-
+-            # do all the work
+-            include( BundleUtilities )
+-            fixup_bundle( ${KICAD_BIN}/gerbview.app/Contents/MacOS/gerbview
+-                \"\"
+-                \"${PYTHON_FRAMEWORK}\"
+-                )
+-            " COMPONENT Runtime
+-        )
+ else()
+     if( MSVC )
+         target_sources( gerbview_kiface PRIVATE ${CMAKE_SOURCE_DIR}/resources/msw/gerbview-dll.rc )
+diff --git a/kicad/CMakeLists.txt b/kicad/CMakeLists.txt
+index f85c5bc..f4a847d 100644
+--- a/kicad/CMakeLists.txt
++++ b/kicad/CMakeLists.txt
+@@ -227,43 +227,6 @@ if( APPLE )
+         # override default embedded path settings
+         ${OSX_BUNDLE_OVERRIDE_PATHS}
+ 
+-        # do all the work
+-
+-        if ( ${PYTHON_FRAMEWORK_HELPER} )
+-            # This idea here is to repair anything that fixup_bundle doesn't handle
+-            # properly for our setup with both Python.framework *and* symlinked subapps
+-            # that's needed for *running* here
+-
+-            # Anything that's needed strictly for packaging and making redistributable
+-            # macOS builds can be defined in kicad-mac-builder
+-
+-            # Of course, making it all work right here would be even slicker,
+-            # but if wishes were horses...
+-
+-            # It would be awesome if we find a better solution (or BundleUtilities works for our corner case better)
+-
+-            execute_process( COMMAND cp -RP ${PYTHON_FRAMEWORK} ${OSX_BUNDLE_INSTALL_LIB_DIR}/)
+-            # We're using cp -RP because CMake's COPY_RESOLVED_BUNDLE... and COPY_DIRECTORY don't handle symlinks correctly
+-
+-            # Add any .so files in the site-packages directory to the list of things to fixup during fixup_bundle
+-            file( GLOB_RECURSE PYTHON_SITE_PACKAGES_LIBS ${OSX_BUNDLE_INSTALL_PYTHON_SITE_PACKAGES_DIR}/*.so )
+-            set( BUNDLE_FIX_LIBS \${BUNDLE_FIX_LIBS} \${PYTHON_SITE_PACKAGES_LIBS} )
+-
+-            fixup_bundle( ${OSX_BUNDLE_INSTALL_BIN_DIR}/kicad
+-                \"\${BUNDLE_FIX_LIBS}\"
+-                \"\${BUNDLE_FIX_DIRS};${PYTHON_FRAMEWORK}\"
+-                IGNORE_ITEM \"Python;python;pythonw;python3;pythonw3;python3.8;pythonw3.8;python3.9;python3.9-intel64\"
+-                )
+-
+-            # BundleUtilities clobbers the rpaths and install_names that we carefully setup in Python.framework, even if
+-            # we mark Python things as IGNORE_ITEMs.  We'll refix them later.
+-        else()
+-            fixup_bundle( ${OSX_BUNDLE_INSTALL_BIN_DIR}/kicad
+-                \"\${BUNDLE_FIX_LIBS}\"
+-                \"\${BUNDLE_FIX_DIRS}\"
+-            )
+-        endif()
+-
+         if( ${SPICE_HELPER} )
+             execute_process( COMMAND install_name_tool -id @executable_path/../PlugIns/sim/libngspice.0.dylib libngspice.0.dylib
+                              WORKING_DIRECTORY ${OSX_BUNDLE_INSTALL_PLUGIN_DIR}/sim )
+diff --git a/pagelayout_editor/CMakeLists.txt b/pagelayout_editor/CMakeLists.txt
+index abb7a0a..bf487c5 100644
+--- a/pagelayout_editor/CMakeLists.txt
++++ b/pagelayout_editor/CMakeLists.txt
+@@ -145,18 +145,6 @@ if( APPLE )
+         DESTINATION ${KICAD_BIN}
+         COMPONENT binary
+         )
+-    install( CODE "
+-        # override default embedded path settings
+-        ${OSX_BUNDLE_OVERRIDE_PATHS}
+-
+-        # do all the work
+-        include( BundleUtilities )
+-        fixup_bundle( ${KICAD_BIN}/pl_editor.app/Contents/MacOS/pl_editor
+-            \"\"
+-            \"${PYTHON_FRAMEWORK}\"
+-            )
+-        " COMPONENT Runtime
+-        )
+ else()
+     if( MSVC )
+         target_sources( pl_editor_kiface PRIVATE ${CMAKE_SOURCE_DIR}/resources/msw/pl_editor-dll.rc )
+diff --git a/pcb_calculator/CMakeLists.txt b/pcb_calculator/CMakeLists.txt
+index f5000b2..8dc2811 100644
+--- a/pcb_calculator/CMakeLists.txt
++++ b/pcb_calculator/CMakeLists.txt
+@@ -143,18 +143,6 @@ if( APPLE )
+         DESTINATION ${KICAD_BIN}
+         COMPONENT binary
+         )
+-    install( CODE "
+-        # override default embedded path settings
+-        ${OSX_BUNDLE_OVERRIDE_PATHS}
+-
+-        # do all the work
+-        include( BundleUtilities )
+-        fixup_bundle( ${KICAD_BIN}/pcb_calculator.app/Contents/MacOS/pcb_calculator
+-            \"\"
+-            \"${PYTHON_FRAMEWORK}\"
+-            )
+-        " COMPONENT Runtime
+-        )
+ else()
+     if( MSVC )
+         target_sources( pcb_calculator_kiface PRIVATE ${CMAKE_SOURCE_DIR}/resources/msw/pcb_calculator-dll.rc  )
+diff --git a/pcbnew/CMakeLists.txt b/pcbnew/CMakeLists.txt
+index fb59e52..3cade84 100644
+--- a/pcbnew/CMakeLists.txt
++++ b/pcbnew/CMakeLists.txt
+@@ -742,18 +742,6 @@ if( APPLE )
+         DESTINATION ${KICAD_BIN}
+         COMPONENT binary
+         )
+-    install( CODE "
+-        # override default embedded path settings
+-        ${OSX_BUNDLE_OVERRIDE_PATHS}
+-
+-        # do all the work
+-        include( BundleUtilities )
+-        fixup_bundle( ${KICAD_BIN}/pcbnew.app/Contents/MacOS/pcbnew
+-            \"\"
+-            \"${PYTHON_FRAMEWORK}\"
+-            )
+-        " COMPONENT Runtime
+-        )
+ else()
+     if( MSVC )
+         target_sources( pcbnew_kiface PRIVATE ${CMAKE_SOURCE_DIR}/resources/msw/pcbnew-dll.rc )
