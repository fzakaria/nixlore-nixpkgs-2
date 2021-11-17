From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] oil: initial build from source
Date: Wed, 17 Nov 2021 18:43:27 +0000
Message-ID: <146419.patch.42c53de539bf@nixpkgs.nixlore.dev>
In-Reply-To: <146419@nixpkgs.nixlore.dev>
References: <146419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146419/commits/42c53de539bf3a79ffc732aeda38344fea097b1e
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/oil/default.nix | 142 +++++++++++++++++++++++++++++++-----
 1 file changed, 124 insertions(+), 18 deletions(-)

diff --git a/pkgs/shells/oil/default.nix b/pkgs/shells/oil/default.nix
index 3d9a2ec24e68..a03338ea43b0 100644
--- a/pkgs/shells/oil/default.nix
+++ b/pkgs/shells/oil/default.nix
@@ -1,42 +1,148 @@
-{ stdenv, lib, fetchurl, withReadline ? true, readline }:
+{ lib
+, stdenv
+, python27Packages
+, callPackage
+, fetchFromGitHub
+, makeWrapper
+, # re2c deps
+  autoreconfHook
+, # py-yajl deps
+  git
+, # oil deps
+  readline
+, cmark
+, file
+, glibcLocales
+, withReadline ? true
+, darwin
+, which
+, cmake
+, python27Full
+}:
 
-stdenv.mkDerivation rec {
-  pname = "oil";
+let
   version = "0.9.3";
+  # rev == present HEAD of release/0.9.3
+  rev = "20d23eed7949548bc897ddcf7701f720c81f438e";
+  src = fetchFromGitHub {
+    owner = "oilshell";
+    repo = "oil";
+    inherit rev;
+    hash = "sha256-wyjydQv7xHY2hNsG/msfHdztFLD40atXM3X2Ib6cl3Q=";
+    fetchSubmodules = true;
+
+    /*
+      It's not critical to drop most of these; the primary target is
+      the vendored fork of Python-2.7.13, which is ~ 55M and over 3200
+      files, dozens of which get interpreter script patches in fixup.
 
-  src = fetchurl {
-    url = "https://www.oilshell.org/download/oil-${version}.tar.xz";
-    sha256 = "sha256-YvNgcvafM3jgO3nY1SVcHRNglOwRQQ208W7oLxZg79o=";
+      Note: -f is necessary to keep it from being a pain to update
+      hash on rev updates. Command will fail w/o and not print hash.
+    */
+    # extraPostFetch = ''
+    #   rm -rf benchmarks metrics py-yajl rfc gold web testdata services demo devtools cpp
+    # '';
+  };
+  re2c = stdenv.mkDerivation rec {
+    pname = "re2c";
+    version = "1.0.3";
+    sourceRoot = "${src.name}/re2c";
+    src = fetchFromGitHub {
+      owner = "skvadrik";
+      repo = "re2c";
+      rev = version;
+      sha256 = "0grx7nl9fwcn880v5ssjljhcb9c5p2a6xpwil7zxpmv0rwnr3yqi";
+    };
+    nativeBuildInputs = [ autoreconfHook ];
+    preCheck = ''
+      patchShebangs run_tests.sh
+    '';
   };
+  patchSrc = fetchFromGitHub {
+    owner = "abathur";
+    repo = "nix-py-dev-oil";
+    rev = "v0.8.12.1";
+    hash = "sha256-7JVnosdcvmVFN3h6SIeeqcJFcyFkai//fFuzi7ThNMY=";
+  };
+in
 
-  postPatch = ''
-    patchShebangs build
-  '';
+  /*
+    Upstream isn't interested in packaging this as a library
+    (or accepting all of the patches we need to do so).
+    This creates one without disturbing upstream too much.
+  */
+stdenv.mkDerivation {
+  pname = "oil";
+  inherit version src;
 
-  preInstall = ''
-    mkdir -p $out/bin
+  # patch to support a python package, pass tests on macOS, etc.
+  patches = [
+    "${patchSrc}/0004-disable-internal-py-yajl-for-nix-built.patch"
+    "${patchSrc}/0006-disable_failing_libc_tests.patch"
+  ];
+
+  # TODO substitue the naked python2 call instead of having python27 as a dependency
+  # TODO fix pythonpath to include py-yajl
+  buildInputs = [ readline cmark cmake python27Full ] ++ lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Carbon ];
+
+  nativeBuildInputs = [ re2c file makeWrapper ];
+
+  configurePhase = ''
+    build/dev.sh yajl-release
+    build/prepare.sh configure
+    build/prepare.sh build-python
+    build/dev.sh all
   '';
 
-  buildInputs = lib.optional withReadline readline;
-  configureFlags = lib.optional withReadline "--with-readline";
+  buildPhase = ''
+    make _bin/oil.ovm-dbg -J$NIX_BUILD_CORES
+    make _release/oil.tar -J$NIX_BUILD_CORES
+  '';
 
-  # Stripping breaks the bundles by removing the zip file from the end.
-  dontStrip = true;
+  _NIX_SHELL_LIBCMARK = "${cmark}/lib/libcmark${stdenv.hostPlatform.extensions.sharedLibrary}";
 
   meta = {
     description = "A new unix shell";
     homepage = "https://www.oilshell.org/";
-
     license = with lib.licenses; [
       psfl # Includes a portion of the python interpreter and standard library
       asl20 # Licence for Oil itself
     ];
-
     maintainers = with lib.maintainers; [ lheckemann alva ];
     changelog = "https://www.oilshell.org/release/${version}/changelog.html";
   };
-
   passthru = {
     shellPath = "/bin/osh";
   };
 }
+# python27Packages.buildPythonPackage {
+#   pname = "oil";
+#   inherit version src;
+
+
+#   propagatedBuildInputs = with python27Packages; [ six typing ];
+
+#   doCheck = true;
+
+#   preBuild = ''
+#     devtools/release.sh quick-oil-tarball
+#   '';
+
+#   postPatch = ''
+#     patchShebangs asdl build core doctools frontend native oil_lang
+#   '';
+
+#   /*
+#     We did convince oil to upstream an env for specifying
+#     this to support a shell.nix. Would need a patch if they
+#     later drop this support. See:
+#     https://github.com/oilshell/oil/blob/46900310c7e4a07a6223eb6c08e4f26460aad285/doctools/cmark.py#L30-L34
+#   */
+
+#   # See earlier note on glibcLocales TODO: verify needed?
+#   LOCALE_ARCHIVE = lib.optionalString (stdenv.buildPlatform.libc == "glibc") "${glibcLocales}/lib/locale/locale-archive";
+
+#   # not exhaustive; just a spot-check for now
+#   pythonImportsCheck = [ "oil" "oil._devbuild" ];
+
+# }
