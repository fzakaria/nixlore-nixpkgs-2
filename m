From: =?utf-8?q?Th=C3=A9o_Zimmermann?= <theo.zimmermann@univ-paris-diderot.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] esy: init at 0.6.6
Date: Tue, 25 Aug 2020 05:08:39 +0000
Message-ID: <96234.patch.027e5e3aadc1@nixpkgs.nixlore.dev>
In-Reply-To: <96234@nixpkgs.nixlore.dev>
References: <96234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96234/commits/027e5e3aadc111b3fa41522ebb096af1da3fdb5b
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following on from PR #65098, this commit makes dose3 compile (all that
was missing was to compile the native version of cudf), and also esy.
Various packages have been updated too, and esy's node dependency
esy-solve-cudf has been packaged. A new overlay is added for
esyOcamlPackages, as mainline cmdliner and angstrom doesn't successfully
compile esy. It's anticipated that more esy-specific deviations might
occur.

Most of these changes were taken and adapted from
https://github.com/esy/esy/pull/994 and
https://github.com/NixOS/nixpkgs/pull/85835

Co-authored-by: Xavier Zwirtz <me@xavierzwirtz.com>
---
 .../ocaml-modules/cudf/default.nix            |  42 +++++
 .../ocaml-modules/dose3/default.nix           |  66 ++++++++
 pkgs/development/tools/ocaml/esy/default.nix  | 151 ++++++++++++++++++
 .../tools/ocaml/esy/solve-cudf.nix            |  53 ++++++
 pkgs/top-level/all-packages.nix               |   9 ++
 pkgs/top-level/ocaml-packages.nix             |  23 +++
 6 files changed, 344 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/cudf/default.nix
 create mode 100644 pkgs/development/ocaml-modules/dose3/default.nix
 create mode 100644 pkgs/development/tools/ocaml/esy/default.nix
 create mode 100644 pkgs/development/tools/ocaml/esy/solve-cudf.nix

diff --git a/pkgs/development/ocaml-modules/cudf/default.nix b/pkgs/development/ocaml-modules/cudf/default.nix
new file mode 100644
index 000000000000..a6daf4f3a26e
--- /dev/null
+++ b/pkgs/development/ocaml-modules/cudf/default.nix
@@ -0,0 +1,42 @@
+{ stdenv, fetchurl, ocaml, ocamlbuild, findlib, ocaml_extlib, perl, ncurses }:
+
+stdenv.mkDerivation rec {
+  pname = "cudf";
+  version = "0.9";
+
+  src = fetchurl {
+    url = "https://gforge.inria.fr/frs/download.php/36602/cudf-0.9.tar.gz";
+    sha256 = "0771lwljqwwn3cryl0plny5a5dyyrj4z6bw66ha5n8yfbpcy8clr";
+  };
+
+  dontConfigure = true;
+
+  nativeBuildInputs = [ ncurses ];
+
+  buildInputs = [
+    ocaml
+    ocamlbuild
+    findlib
+    perl
+  ];
+
+  propagatedBuildInputs = [ ocaml_extlib ];
+
+  makeFlags = [
+    "OCAMLLIBDIR=$(out)/lib"
+    "BINDIR=$(out)/bin"
+    "LIBDIR=$(out)/lib"
+  ];
+
+  buildPhase = ''
+    make all opt
+  '';
+
+  createFindlibDestdir = true;
+
+  meta = {
+    description = "CUDF (for Common Upgradeability Description Format) is a format for describing upgrade scenarios in package-based Free and Open Source Software distribution.";
+    license = stdenv.lib.licenses.lgpl3;
+    homepage = "http://www.mancoosi.org/cudf/";
+  };
+}
diff --git a/pkgs/development/ocaml-modules/dose3/default.nix b/pkgs/development/ocaml-modules/dose3/default.nix
new file mode 100644
index 000000000000..9a3bec2074bf
--- /dev/null
+++ b/pkgs/development/ocaml-modules/dose3/default.nix
@@ -0,0 +1,66 @@
+{ stdenv, fetchurl, ocaml, ocamlbuild, findlib
+, cppo, cudf, ocamlgraph, ocaml_extlib, re, perl, ncurses }:
+
+let base_patch_url = "https://raw.githubusercontent.com/ocaml/opam-repository/master/packages/dose3/dose3.5.0.1/files";
+in
+
+stdenv.mkDerivation rec {
+  pname = "dose3";
+  version = "5.0.1";
+
+  src = fetchurl {
+    url = "https://gforge.inria.fr/frs/download.php/file/36063/dose3-5.0.1.tar.gz";
+    sha256 = "00yvyfm4j423zqndvgc1ycnmiffaa2l9ab40cyg23pf51qmzk2jm";
+  };
+
+  patches = [
+    (fetchurl {
+      url = "${base_patch_url}/0001-Install-mli-cmx-etc.patch";
+      sha256 = "1cp2sjkv5psl7lpy6bziv6vihig1z09pp4xq1fdj7yz6lgz1z7xi";
+    })
+    (fetchurl {
+      url = "${base_patch_url}/0002-dont-make-printconf.patch";
+      sha256 = "0gzqm4p9p2gnn1cgl2r8m4lvzp5ap2lcdzsvi77i4p8pyzrybjnl";
+    })
+    (fetchurl {
+      url = "${base_patch_url}/0003-Fix-for-ocaml-4.06.patch";
+      sha256 = "02zxwn2hh861inc0r5707dymwh2aj9z3maqcan1cnhwfwshp59bv";
+    })
+    (fetchurl {
+      url = "${base_patch_url}/0004-Add-unix-as-dependency-to-dose3.common-in-META.in.patch";
+      sha256 = "0zdfh47bcx66b5lch5mn6lwdc67pvlwsnhvfwjrg7kiqssvgn0l1";
+    })
+  ];
+
+  nativeBuildInputs = [ ncurses ]; # for tput
+
+  buildInputs = [
+    ocaml
+    ocamlbuild
+    findlib
+    cppo
+    cudf
+    ocamlgraph
+    ocaml_extlib
+    re
+    perl
+  ];
+
+  makeFlags = [
+    "BINDIR=$(out)/bin"
+    "LIBDIR=$(out)/lib"
+  ];
+
+  preInstall = ''
+    substituteInPlace Makefile.config \
+      --replace "-destdir \$(LIBDIR)" ""
+  '';
+
+  createFindlibDestdir = true;
+
+  meta = {
+    description = "Dose library (part of Mancoosi tools).";
+    license = stdenv.lib.licenses.lgpl3;
+    homepage = "http://www.mancoosi.org/software/";
+  };
+}
diff --git a/pkgs/development/tools/ocaml/esy/default.nix b/pkgs/development/tools/ocaml/esy/default.nix
new file mode 100644
index 000000000000..bbcf26513172
--- /dev/null
+++ b/pkgs/development/tools/ocaml/esy/default.nix
@@ -0,0 +1,151 @@
+{ stdenv, fetchFromGitHub, fetchurl, buildDunePackage, ocamlPackages, esy-solve-cudf, reason, coreutils, makeWrapper, buildFHSUserEnv, glibc, lib, runtimeShell, writeScript }:
+let
+  fhsEnv = buildFHSUserEnv {
+    name = "esy-fhs-env";
+    multiPkgs = pkgs:
+      with pkgs; [
+        bash
+        stdenv.cc
+        coreutils
+        gnumake
+        curl
+        git
+        perl # for shasum
+        m4
+        binutils
+        gnupatch
+        unzip
+      ];
+    runScript = writeScript "esy-run" ''
+      #!${runtimeShell}
+      run="$1"
+      if [ "$run" = "" ]; then
+        echo "Usage: esy-run command-to-run args..." >&2
+        exit 1
+      fi
+      shift
+      exec -- "$run" "$@"
+    '';
+  };
+in
+buildDunePackage rec {
+  pname = "esy";
+  version = "0.6.6";
+
+  srcs = [
+    (fetchFromGitHub {
+      owner = "esy";
+      repo = "esy";
+      rev = "v${version}";
+      sha256 = "17jqc1jj6fmmr9js1vks3fpl2969xmd9n9bhgh7cihwmlwdrs2j6";
+    })
+    (fetchurl {
+      url = "https://registry.npmjs.org/esy/${version}";
+      sha256 = "1j55l860gkg2zbdwlr5xg4vkpjw6zds68cjk9gz069w18gfr8qis";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace esy-build/Scope.re \
+      --replace "/bin/bash" "/usr/bin/env bash"
+    substituteInPlace esy-install/Fetch.re \
+      --replace "/bin/bash" "/usr/bin/env bash"
+    substituteInPlace bin/Project.re \
+      --replace "/bin/bash" "/usr/bin/env bash"
+    substituteInPlace bin/esy.re \
+      --replace "/bin/bash" "/usr/bin/env bash"
+  '';
+
+  outputs = [ "out" "npm" ];
+
+  unpackPhase = '' # basically the default unpackPhase, just only on first source
+    runHook preUnpack
+    set -- $srcs
+    unpackFile $1
+    sourceRoot="source"
+    chmod -R u+w -- $sourceRoot
+    runHook postUnpack
+  '';
+
+  useDune2 = true;
+
+  buildInputs = with ocamlPackages; [
+    angstrom
+    astring
+    bos
+    cmdliner
+    cudf
+    dose3
+    dune-configurator
+    fmt
+    logs
+    lwt_ppx
+    opam-file-format
+    opam-format
+    opam-state
+    ppx_deriving
+    ppx_deriving_yojson
+    ppx_expect
+    ppx_here
+    ppx_inline_test
+    ppx_let
+    ppx_sexp_conv
+    ppxlib
+    re
+    reason
+    rresult
+    yojson
+    makeWrapper
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+    dune build -p ${pname},${pname}-build-package
+    runHook postBuild
+  '';
+
+  # |- bin
+  #   |- esy
+  # |- lib
+  #   |- default
+  #     |- bin
+  #       |- esy.exe
+  #       |- esyInstallRelease.js
+  #     |- esy-build-package
+  #       |- bin
+  #       |- esyBuildPackageCommand.exe
+  #       |- esyRewritePrefixCommand.exe
+  #   |- node_modules
+  #     |- esy-solve-cudf
+  #       |- package.json
+  #       |- esySolveCudfCommand.exe
+  # |- package.json
+
+  postInstall = ''
+    mkdir -p $out/lib/default/bin
+    mkdir -p $out/lib/default/esy-build-package/bin
+    mkdir -p $out/lib/node_modules/esy-solve-cudf
+    mv $out/bin/esy $out/lib/default/bin/esy.exe
+    mv $out/bin/esyInstallRelease.js $out/lib/default/bin/
+    mv $out/bin/esy-build-package $out/lib/default/esy-build-package/bin/esyBuildPackageCommand.exe
+    mv $out/bin/esy-rewrite-prefix $out/lib/default/esy-build-package/bin/esyRewritePrefixCommand.exe
+    chmod +x $out/lib/default/bin/esy.exe
+    makeWrapper ${fhsEnv}/bin/esy-fhs-env $out/bin/esy \
+      --add-flags "$out/lib/default/bin/esy.exe"
+    set -- $srcs
+    cp $2 $out/package.json
+
+    # install esy-solve-cudf dependency
+    cp ${esy-solve-cudf}/bin/esy-solve-cudf $out/lib/node_modules/esy-solve-cudf/esySolveCudfCommand.exe
+    cp ${esy-solve-cudf.npm}/package.json $out/lib/node_modules/esy-solve-cudf/package.json
+
+    mkdir $npm
+    cp $2 $npm/package.json
+  '';
+
+  meta = {
+    description = "package.json workflow for native development with Reason/OCaml";
+    license = stdenv.lib.licenses.bsd2;
+    homepage = "https://esy.sh";
+  };
+}
diff --git a/pkgs/development/tools/ocaml/esy/solve-cudf.nix b/pkgs/development/tools/ocaml/esy/solve-cudf.nix
new file mode 100644
index 000000000000..5f48ec56be25
--- /dev/null
+++ b/pkgs/development/tools/ocaml/esy/solve-cudf.nix
@@ -0,0 +1,53 @@
+{ stdenv, fetchurl, fetchFromGitHub, buildDunePackage, ocamlPackages }:
+
+buildDunePackage rec {
+  pname = "esy-solve-cudf";
+  version = "0.1.10";
+
+  srcs = [
+    (fetchFromGitHub {
+      owner = "andreypopp";
+      repo = "esy-solve-cudf";
+      rev = "d293f2116def0b0b02eef487158ae440d21cc8db";
+      sha256 = "174q1wkr31dn8vsvnlj4hzfgvbamqq74n7wxhbccriqmv8lz5a3g";
+      fetchSubmodules = true;
+    })
+    (fetchurl {
+      url = "https://registry.npmjs.org/esy-solve-cudf/${version}";
+      sha256 = "19m793mydd8gcgw1mbn7pd8fw2rhnd00k5wpa4qkx8a3zn6crjjf";
+    })
+  ];
+
+  outputs = [ "out" "npm" ];
+
+  buildInputs = with ocamlPackages; [ ocaml findlib ];
+  propagatedBuildInputs = with ocamlPackages; [ cmdliner cudf ocaml_extlib ];
+
+  unpackPhase = '' # basically the default unpackPhase, just only on first source
+    runHook preUnpack
+    set -- $srcs
+    unpackFile $1
+    sourceRoot="source"
+    chmod -R u+w -- $sourceRoot
+    runHook postUnpack
+  '';
+
+  buildPhase = ''
+    runHook preBuild
+    dune build -p ${pname},mccs
+    runHook postBuild
+  '';
+
+  postInstall = ''
+    mkdir $npm
+    set -- $srcs
+    cp $2 $npm/package.json
+  '';
+
+  meta = {
+    homepage = https://github.com/andreypopp/esy-solve-cudf;
+    description = "package.json workflow for native development with Reason/OCaml";
+    license = stdenv.lib.licenses.gpl3;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4ecb0f23479b..bafeca4adc6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -282,6 +282,15 @@ in
 
   fet-sh = callPackage ../tools/misc/fet-sh { };
 
+  esy = callPackage ../development/tools/ocaml/esy {
+    ocamlPackages = ocaml-ng.esyOcamlPackages;
+    inherit (ocaml-ng.esyOcamlPackages) reason buildDunePackage;
+    esy-solve-cudf = callPackage ../development/tools/ocaml/esy/solve-cudf.nix {
+      ocamlPackages = ocaml-ng.esyOcamlPackages;
+      buildDunePackage = ocaml-ng.esyOcamlPackages.buildDunePackage;
+    };
+  };
+
   fetchbower = callPackage ../build-support/fetchbower {
     inherit (nodePackages) bower2nix;
   };
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index dfc2fd2fb98f..169f83b80281 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -191,6 +191,8 @@ let
       inherit (pkgs) curl;
     };
 
+    cudf = callPackage ../development/ocaml-modules/cudf/default.nix { };
+
     curses = callPackage ../development/ocaml-modules/curses { };
 
     ctypes = callPackage ../development/ocaml-modules/ctypes { };
@@ -211,6 +213,8 @@ let
 
     domain-name = callPackage ../development/ocaml-modules/domain-name { };
 
+    dose3 = callPackage ../development/ocaml-modules/dose3 { };
+
     dtoa = callPackage ../development/ocaml-modules/dtoa { };
 
     duff = callPackage ../development/ocaml-modules/duff { };
@@ -1224,4 +1228,23 @@ in let inherit (pkgs) callPackage; in rec
   ocamlPackages_latest = ocamlPackages_4_10;
 
   ocamlPackages = ocamlPackages_4_10;
+
+  esyOcamlPackages = ocamlPackages_4_09.overrideScope' (self: super: {
+    cmdliner = super.cmdliner.overrideAttrs (oldAttrs : {
+      src = pkgs.fetchFromGitHub {
+        owner = "esy-ocaml";
+        repo = "cmdliner";
+        rev = "e9316bc34e4781ffdd51ffe6f2de7c59b36c741e";
+        sha256 = "0dly2gskcfh2cari5s87bfqahkf8jsxrzp2wb0madl3v9dgmil3b";
+      };
+    });
+    angstrom = super.angstrom.overrideAttrs (oldAttrs : {
+      src = pkgs.fetchFromGitHub {
+        owner = "esy-ocaml";
+        repo = "angstrom";
+        rev = "5a06a0c1a1f8fda4252717a5cf2c5daace8bc77d";
+        sha256 = "1a5kha7587ffw1l0q9s21kmh6ma75786p584bscq4bf0bkaywy4g";
+      };
+    });
+  });
 }
