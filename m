From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcl: Refactor to use fixed-point mkDerivation
Date: Fri, 02 Jun 2023 15:59:57 +0000
Message-ID: <235614.patch.6ee089a02bd3@nixpkgs.nixlore.dev>
In-Reply-To: <235614@nixpkgs.nixlore.dev>
References: <235614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235614/commits/6ee089a02bd3c2bc82eef0d37701d45d1e7eca21
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/generic.nix | 109 ++++++++----------
 1 file changed, 50 insertions(+), 59 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 6ce6e35189bf..4369b7f16752 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -5,63 +5,54 @@
 , ...
 }:
 
-let
-  baseInterp =
-    stdenv.mkDerivation {
-      pname = "tcl";
-      inherit version src;
-
-      outputs = [ "out" "man" ];
-
-      setOutputFlags = false;
-
-      preConfigure = ''
-        cd unix
-      '';
-
-      configureFlags = [
-        "--enable-threads"
-        # Note: using $out instead of $man to prevent a runtime dependency on $man.
-        "--mandir=${placeholder "out"}/share/man"
-        "--enable-man-symlinks"
-        # Don't install tzdata because NixOS already has a more up-to-date copy.
-        "--with-tzdata=no"
-        "tcl_cv_strtod_unbroken=ok"
-      ] ++ lib.optional stdenv.is64bit "--enable-64bit";
-
-      enableParallelBuilding = true;
-
-      postInstall = let
-        dllExtension = stdenv.hostPlatform.extensions.sharedLibrary;
-      in ''
-        make install-private-headers
-        ln -s $out/bin/tclsh${release} $out/bin/tclsh
-        ln -s $out/lib/libtcl${release}${dllExtension} $out/lib/libtcl${dllExtension}
-      '';
-
-      meta = with lib; {
-        description = "The Tcl scripting language";
-        homepage = "https://www.tcl.tk/";
-        license = licenses.tcltk;
-        platforms = platforms.all;
-        maintainers = with maintainers; [ agbrooks ];
-      };
-
-      passthru = rec {
-        inherit release version;
-        libPrefix = "tcl${release}";
-        libdir = "lib/${libPrefix}";
-        tclPackageHook = callPackage ({ buildPackages }: makeSetupHook {
-          name = "tcl-package-hook";
-          propagatedBuildInputs = [ buildPackages.makeWrapper ];
-        } ./tcl-package-hook.sh) {};
-      };
-    };
-
-  mkTclDerivation = callPackage ./mk-tcl-derivation.nix { tcl = baseInterp; };
-
-in baseInterp.overrideAttrs (self: {
-     passthru = self.passthru // {
-       inherit mkTclDerivation;
-     };
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tcl";
+  inherit version src;
+
+  outputs = [ "out" "man" ];
+
+  setOutputFlags = false;
+
+  preConfigure = ''
+    cd unix
+  '';
+
+  configureFlags = [
+    "--enable-threads"
+    # Note: using $out instead of $man to prevent a runtime dependency on $man.
+    "--mandir=${placeholder "out"}/share/man"
+    "--enable-man-symlinks"
+    # Don't install tzdata because NixOS already has a more up-to-date copy.
+    "--with-tzdata=no"
+    "tcl_cv_strtod_unbroken=ok"
+  ] ++ lib.optional stdenv.is64bit "--enable-64bit";
+
+  enableParallelBuilding = true;
+
+  postInstall = let
+    dllExtension = stdenv.hostPlatform.extensions.sharedLibrary;
+  in ''
+    make install-private-headers
+    ln -s $out/bin/tclsh${release} $out/bin/tclsh
+    ln -s $out/lib/libtcl${release}${dllExtension} $out/lib/libtcl${dllExtension}
+  '';
+
+  meta = with lib; {
+    description = "The Tcl scripting language";
+    homepage = "https://www.tcl.tk/";
+    license = licenses.tcltk;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ agbrooks ];
+  };
+
+  passthru = rec {
+    inherit release version;
+    libPrefix = "tcl${release}";
+    libdir = "lib/${libPrefix}";
+    tclPackageHook = callPackage ({ buildPackages }: makeSetupHook {
+      name = "tcl-package-hook";
+      propagatedBuildInputs = [ buildPackages.makeWrapper ];
+    } ./tcl-package-hook.sh) {};
+    mkTclDerivation = callPackage ./mk-tcl-derivation.nix { tcl = finalAttrs.finalPackage; };
+  };
 })
