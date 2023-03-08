From: "ruby0b" <106119328+ruby0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.glualint: init at 1.24.1
Date: Wed, 08 Mar 2023 13:38:18 +0000
Message-ID: <220153.patch.5a089fbf09c9@nixpkgs.nixlore.dev>
In-Reply-To: <220153@nixpkgs.nixlore.dev>
References: <220153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220153/commits/5a089fbf09c9b1727d871e563b70820ad1ee743d
X-GitHub-Login: ruby0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/non-hackage-packages.nix  |   2 +
 pkgs/development/tools/glualint/default.nix   | 104 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 3 files changed, 108 insertions(+)
 create mode 100644 pkgs/development/tools/glualint/default.nix

diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
index beb81a58d863..803b5c5dfb8e 100644
--- a/pkgs/development/haskell-modules/non-hackage-packages.nix
+++ b/pkgs/development/haskell-modules/non-hackage-packages.nix
@@ -38,4 +38,6 @@ self: super: {
   # Unofficial fork until PRs are merged https://github.com/pcapriotti/optparse-applicative/pulls/roberth
   # cabal2nix --maintainer roberth https://github.com/hercules-ci/optparse-applicative.git > pkgs/development/misc/haskell/hercules-ci-optparse-applicative.nix
   hercules-ci-optparse-applicative = self.callPackage ../misc/haskell/hercules-ci-optparse-applicative.nix {};
+
+  glualint = self.callPackage ../tools/glualint {};
 }
diff --git a/pkgs/development/tools/glualint/default.nix b/pkgs/development/tools/glualint/default.nix
new file mode 100644
index 000000000000..25c79cb962a1
--- /dev/null
+++ b/pkgs/development/tools/glualint/default.nix
@@ -0,0 +1,104 @@
+{ mkDerivation
+, aeson
+, array
+, base
+, bytestring
+, containers
+, directory
+, deepseq
+, filemanip
+, filepath
+, ListLike
+, MissingH
+, mtl
+, optparse-applicative
+, parsec
+, pretty
+, signal
+, lib
+, uu-parsinglib
+, uuagc
+, uuagc-cabal
+, vector
+, pkgs
+, fetchFromGitHub
+}:
+mkDerivation rec {
+  # Clean up the source of the derivation to prevent rebuilds
+  src = lib.cleanSourceWith {
+    src = fetchFromGitHub {
+      owner = "FPtje";
+      repo = "GLuaFixer";
+      rev = "1.24.1";
+      hash = "sha256-zL0GcrNihSOaw5JkDi04ipOmBq8idj2m0VCKU2J1ZbA=";
+    };
+    filter = path: type:
+      let
+        suffixAllowlist = [
+          ".ag"
+          ".cabal"
+          ".hs"
+          "AGGenerator.sh"
+          "LICENSE"
+        ];
+        suffixDenylist = [
+          "release-linux.sh"
+        ];
+      in
+      ((type == "directory") ||
+      (builtins.any (suffix: lib.hasSuffix suffix path) suffixAllowlist)
+      ) &&
+      !(builtins.any (suffix: lib.hasSuffix suffix path) suffixDenylist) &&
+      # Simple library function to remove git related files.
+      lib.cleanSourceFilter path type
+    ;
+  };
+
+  pname = "glualint-lib";
+  version = "0.1.0.0";
+  isLibrary = true;
+  isExecutable = true;
+  buildDepends = [ uuagc uuagc-cabal ];
+  libraryHaskellDepends = [
+    aeson
+    array
+    base
+    bytestring
+    containers
+    directory
+    filemanip
+    filepath
+    ListLike
+    MissingH
+    mtl
+    optparse-applicative
+    parsec
+    pretty
+    signal
+    uu-parsinglib
+    uuagc
+    uuagc-cabal
+    deepseq
+
+    # Require haskellPackages' uuagc and uuagc-cabal specifically
+    # Otherwise compilation with ghcjs will fuck up.
+    pkgs.haskellPackages.uuagc
+    pkgs.haskellPackages.uuagc-cabal
+    vector
+  ];
+  executableHaskellDepends = [ base directory ];
+
+  preBuild = ''
+    printf "Generating attribute grammar haskell files"
+    ${uuagc}/bin/uuagc --haskellsyntax --data src/GLua/AG/AST.ag
+    ${uuagc}/bin/uuagc --haskellsyntax --data --strictdata src/GLua/AG/Token.ag
+    ${uuagc}/bin/uuagc --catas --haskellsyntax --semfuns --wrappers --signatures src/GLua/AG/PrettyPrint.ag
+    ${uuagc}/bin/uuagc --catas --haskellsyntax --semfuns --wrappers --signatures --optimize src/GLuaFixer/AG/LexLint.ag
+    ${uuagc}/bin/uuagc --catas --haskellsyntax --semfuns --wrappers --signatures --optimize src/GLuaFixer/AG/ASTLint.ag
+  '';
+
+  homepage = "https://github.com/FPtje/GLuaFixer";
+  description = "Linter for Garry's mod Lua";
+  license = lib.licenses.lgpl21;
+  # maintainers = with lib.maintainers; [ ruby0b ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2798f559bde..0ec57400991d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17103,6 +17103,8 @@ with pkgs;
 
   global = callPackage ../development/tools/misc/global { };
 
+  glualint = haskell.lib.compose.justStaticExecutables haskellPackages.glualint;
+
   gnatcoll-db2ada = callPackage ../development/libraries/ada/gnatcoll/db.nix {
     component = "gnatcoll_db2ada";
   };
