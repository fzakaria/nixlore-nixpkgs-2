From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] qt-5: add buildPackages.stdenv.cc to nativeBuildInputs
Date: Thu, 09 Mar 2023 09:43:52 +0000
Message-ID: <220310.patch.cfa4de59bf96@nixpkgs.nixlore.dev>
In-Reply-To: <220310@nixpkgs.nixlore.dev>
References: <220310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220310/commits/cfa4de59bf966ae90a70c22e75a09ca7765b4283
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Qmake expects to be able to find the host's C compiler in the $PATH
when cross compiling.  Let's add it.

Co-authored-by: superherointj <5861043+superherointj@users.noreply.github.com>
---
 pkgs/development/libraries/qt-5/5.15/default.nix   |  2 +-
 pkgs/development/libraries/qt-5/modules/qtbase.nix |  8 +++++++-
 pkgs/development/libraries/qt-5/qtModule.nix       | 14 ++++++++++++--
 3 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
index 8560779b8d03..a5473c54257f 100644
--- a/pkgs/development/libraries/qt-5/5.15/default.nix
+++ b/pkgs/development/libraries/qt-5/5.15/default.nix
@@ -106,7 +106,7 @@ let
         import ../qtModule.nix
         {
           inherit perl;
-          inherit lib;
+          inherit lib stdenv buildPackages;
           # Use a variant of mkDerivation that does not include wrapQtApplications
           # to avoid cyclic dependencies between Qt modules.
           mkDerivation =
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index ef1192e6b106..b1d949c32ed3 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -25,6 +25,8 @@
 , developerBuild ? false
 , decryptSslTraffic ? false
 , testers
+
+, buildPackages
 }:
 
 let
@@ -77,7 +79,11 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional (postgresql != null) postgresql;
 
   nativeBuildInputs = [ bison flex gperf lndir perl pkg-config which ]
-    ++ lib.optionals stdenv.isDarwin [ xcbuild ];
+    ++ lib.optionals stdenv.isDarwin [ xcbuild ]
+    # `qtbase` expects to find `cc` (with no prefix) in the
+    # `$PATH`, so the following is needed even if
+    # `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
+    ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.stdenv.cc;
 
   propagatedNativeBuildInputs = [ lndir ];
 
diff --git a/pkgs/development/libraries/qt-5/qtModule.nix b/pkgs/development/libraries/qt-5/qtModule.nix
index 9abd9fabc957..9a1be6157605 100644
--- a/pkgs/development/libraries/qt-5/qtModule.nix
+++ b/pkgs/development/libraries/qt-5/qtModule.nix
@@ -1,4 +1,9 @@
-{ lib, mkDerivation, perl }:
+{ lib
+, stdenv
+, mkDerivation
+, perl
+, buildPackages
+}:
 
 let inherit (lib) licenses maintainers platforms; in
 
@@ -16,7 +21,12 @@ mkDerivation (args // {
   inherit pname version src;
   patches = (args.patches or []) ++ (patches.${pname} or []);
 
-  nativeBuildInputs = (args.nativeBuildInputs or []) ++ [ perl self.qmake ];
+  nativeBuildInputs = (args.nativeBuildInputs or [])
+                      ++ [ perl self.qmake ]
+                      # `qmake` expects to find `cc` (with no prefix) in the
+                      # `$PATH`, so the following is needed even if
+                      # `stdenv.buildPlatform.canExecute stdenv.hostPlatform`
+                      ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) buildPackages.stdenv.cc;
   propagatedBuildInputs = args.qtInputs ++ (args.propagatedBuildInputs or []);
 
   outputs = args.outputs or [ "out" "dev" ];
