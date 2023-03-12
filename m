From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] pjsip: add darwin install_name workaround
Date: Sun, 12 Mar 2023 19:41:31 +0000
Message-ID: <220884.patch.c1d0f0f75d1f@nixpkgs.nixlore.dev>
In-Reply-To: <220884@nixpkgs.nixlore.dev>
References: <220884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220884/commits/c1d0f0f75d1fd12efd3e15d24a1f2cb76297a2ff
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently all libraries refer to eachother using ../lib or ../../lib
instead of using their absolute paths. Whenever another library links
against these libraries, they will also use relative paths.

fixDarwinDylibNames usually fixes relative library paths, but it only
supports libraries in the same directory where no `../` is used.

This is why this workaround is needed instead of fixDarwinDylibNames.
Lastly, applying install_name_tool to some of the libraries resulted in
an error regarding headerpad being too small to fit the new
install_name. headerpad_max_install_names was applied to circumvent
this.
---
 .../applications/networking/pjsip/default.nix | 44 ++++++++++++++++---
 1 file changed, 37 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/pjsip/default.nix b/pkgs/applications/networking/pjsip/default.nix
index 9e7003ce1167..7e957c8fdfc9 100644
--- a/pkgs/applications/networking/pjsip/default.nix
+++ b/pkgs/applications/networking/pjsip/default.nix
@@ -6,7 +6,6 @@
 , libsamplerate
 , swig
 , alsa-lib
-, fixDarwinDylibNames
 , AppKit
 , CoreFoundation
 , Security
@@ -42,15 +41,16 @@ stdenv.mkDerivation rec {
   ];
 
   nativeBuildInputs =
-    lib.optionals pythonSupport [ swig python3 ]
-    # Some of the .dylib files contain relative references. fixDarwinDylibNames
-    # fixes these.
-    ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
+    lib.optionals pythonSupport [ swig python3 ];
 
   buildInputs = [ openssl libsamplerate ]
     ++ lib.optional stdenv.isLinux alsa-lib
     ++ lib.optionals stdenv.isDarwin [ AppKit CoreFoundation Security ];
 
+
+  NIX_CFLAGS_LINK = lib.optionalString stdenv.isDarwin
+                      "-headerpad_max_install_names";
+
   postBuild = lib.optionalString pythonSupport ''
     make -C pjsip-apps/src/swig/python
   '';
@@ -76,8 +76,38 @@ stdenv.mkDerivation rec {
     (cd pjsip-apps/src/swig/python && \
       python setup.py install --prefix=$py
     )
-  '' + lib.optionalString (stdenv.isDarwin && pythonSupport) ''
-    install_name_tool -change libpjsua2.dylib.2 $out/lib/libpjsua2.dylib.2 $py/${python3.sitePackages}/*.so
+  '' + lib.optionalString stdenv.isDarwin ''
+    # On MacOS relative paths are used to refer to libraries. All libraries use
+    # a relative path like ../lib/*.dylib or ../../lib/*.dylib. We need to
+    # rewrite these to use absolute ones.
+
+    # First, find all libraries (and their symlinks) in our outputs to define
+    # the install_name_tool -change arguments we should pass.
+    readarray -t libraries < <(
+      for outputName in $(getAllOutputNames)
+      do
+        find "''${!outputName}" \( -name '*.dylib*' -o -name '*.so*' \)
+      done
+    )
+
+    # Determine the install_name_tool -change arguments that are going to be
+    # applied to all libraries.
+    change_args=()
+    for lib in "''${libraries[@]}"
+    do
+      lib_name="$(basename $lib)"
+      change_args+=(-change ../lib/$lib_name $lib)
+      change_args+=(-change ../../lib/$lib_name $lib)
+    done
+
+    # Rewrite id and library refences for all non-symlinked libraries.
+    for lib in "''${libraries[@]}"
+    do
+      if [ -f "$lib" ]
+      then
+        install_name_tool -id $lib "''${change_args[@]}" $lib
+      fi
+    done
   '';
 
   # We need the libgcc_s.so.1 loadable (for pthread_cancel to work)
