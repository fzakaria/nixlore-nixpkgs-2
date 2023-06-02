From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tclPackages: init
Date: Fri, 02 Jun 2023 15:59:58 +0000
Message-ID: <235614.patch.9c6aa395f7e8@nixpkgs.nixlore.dev>
In-Reply-To: <235614@nixpkgs.nixlore.dev>
References: <235614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235614/commits/9c6aa395f7e8fd00356fe41f52b837ff37160342
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/tcl/generic.nix | 12 +++++++++++-
 pkgs/development/libraries/tcllib/default.nix | 19 -------------------
 .../tcl-modules/tcllib/default.nix            | 19 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  4 ++--
 pkgs/top-level/tcl-packages.nix               |  8 ++++++++
 6 files changed, 41 insertions(+), 22 deletions(-)
 delete mode 100644 pkgs/development/libraries/tcllib/default.nix
 create mode 100644 pkgs/development/tcl-modules/tcllib/default.nix
 create mode 100644 pkgs/top-level/tcl-packages.nix

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 4369b7f16752..b3961cc6ccde 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -1,7 +1,9 @@
-{ lib, stdenv, callPackage, makeSetupHook
+{ lib, stdenv, callPackage, newScope, makeSetupHook
 
 # Version specific stuff
 , release, version, src
+
+, config
 , ...
 }:
 
@@ -54,5 +56,13 @@ stdenv.mkDerivation (finalAttrs: {
       propagatedBuildInputs = [ buildPackages.makeWrapper ];
     } ./tcl-package-hook.sh) {};
     mkTclDerivation = callPackage ./mk-tcl-derivation.nix { tcl = finalAttrs.finalPackage; };
+    pkgs =
+      let
+        packages = import ../../../top-level/tcl-packages.nix { tcl = finalAttrs.finalPackage; };
+        scope = lib.makeScope newScope packages;
+        # Allows extending all tcl package sets with overlays
+        extension = lib.composeManyExtensions config.tclPackagesExtensions or [];
+      in
+      scope.overrideScope' extension;
   };
 })
diff --git a/pkgs/development/libraries/tcllib/default.nix b/pkgs/development/libraries/tcllib/default.nix
deleted file mode 100644
index cd087045a8a3..000000000000
--- a/pkgs/development/libraries/tcllib/default.nix
+++ /dev/null
@@ -1,19 +0,0 @@
-{ lib, fetchurl, tcl }:
-
-tcl.mkTclDerivation rec {
-  pname = "tcllib";
-  version = "1.21";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/tcllib/tcllib-${version}.tar.gz";
-    sha256 = "sha256-RrK7XsgEk2OuAWRa8RvaO9tdsQYp6AfYHRrUbNG+rVA=";
-  };
-
-  meta = {
-    homepage = "https://core.tcl-lang.org/tcllib/";
-    description = "Tcl-only library of standard routines for Tcl";
-    license = lib.licenses.tcltk;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ fgaz ];
-  };
-}
diff --git a/pkgs/development/tcl-modules/tcllib/default.nix b/pkgs/development/tcl-modules/tcllib/default.nix
new file mode 100644
index 000000000000..cd087045a8a3
--- /dev/null
+++ b/pkgs/development/tcl-modules/tcllib/default.nix
@@ -0,0 +1,19 @@
+{ lib, fetchurl, tcl }:
+
+tcl.mkTclDerivation rec {
+  pname = "tcllib";
+  version = "1.21";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/tcllib/tcllib-${version}.tar.gz";
+    sha256 = "sha256-RrK7XsgEk2OuAWRa8RvaO9tdsQYp6AfYHRrUbNG+rVA=";
+  };
+
+  meta = {
+    homepage = "https://core.tcl-lang.org/tcllib/";
+    description = "Tcl-only library of standard routines for Tcl";
+    license = lib.licenses.tcltk;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ fgaz ];
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 67538ab89e2e..233c89911ddc 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1613,6 +1613,7 @@ mapAliases ({
   tangogps = foxtrotgps; # Added 2020-01-26
   taplo-cli = taplo; # Added 2022-07-30
   taplo-lsp = taplo; # Added 2022-07-30
+  tcllib = tclPackages.tcllib; # Added 2022-06-02
   tdesktop = telegram-desktop; # Added 2023-04-07
   tdm = throw "tdm has been removed because nobody can figure out how to fix OpenAL integration. Use precompiled binary and `steam-run` instead";
   teleconsole = throw "teleconsole is archived by upstream"; # Added 2022-04-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 35d07c59568d..e2bdf6e93616 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17447,6 +17447,8 @@ with pkgs;
   tcl-8_5 = callPackage ../development/interpreters/tcl/8.5.nix { };
   tcl-8_6 = callPackage ../development/interpreters/tcl/8.6.nix { };
 
+  tclPackages = recurseIntoAttrs tcl.pkgs;
+
   tclreadline = callPackage ../development/interpreters/tclreadline { };
 
   eltclsh = callPackage ../development/tools/eltclsh { };
@@ -24331,8 +24333,6 @@ with pkgs;
 
   tclap = callPackage ../development/libraries/tclap { };
 
-  tcllib = callPackage ../development/libraries/tcllib { };
-
   tcltls = callPackage ../development/libraries/tcltls { };
 
   tclx = callPackage ../development/libraries/tclx { };
diff --git a/pkgs/top-level/tcl-packages.nix b/pkgs/top-level/tcl-packages.nix
new file mode 100644
index 000000000000..43508471c18d
--- /dev/null
+++ b/pkgs/top-level/tcl-packages.nix
@@ -0,0 +1,8 @@
+{ tcl }:
+self: {
+  inherit tcl;
+  tclPackages = self;
+  inherit (tcl) mkTclDerivation;
+
+  tcllib = self.callPackage ../development/tcl-modules/tcllib { };
+}
