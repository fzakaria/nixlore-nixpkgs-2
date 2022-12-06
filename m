From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 06 Dec 2022 19:14:10 +0000
Message-ID: <175649.c1339851719@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1339851719
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

current env var diff

```nix
let
  pkgs = ((builtins.getFlake "nixpkgs").legacyPackages.${builtins.currentSystem});
  pkgsStructured = import ./. { config = { structuredAttrsByDefault = true; }; };

  expand-response-params = pkgs.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.cc.expand-response-params.overrideAttrs (previousAttrs: {
    buildPhase = ''
      dumpVars
      cp $NIX_BUILD_TOP/env-vars $out
      exit
    '';
  });
  expand-response-params-structured = pkgsStructured.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.cc.expand-response-params.overrideAttrs (previousAttrs: {
    buildPhase = ''
      dumpVars
      cp $NIX_BUILD_TOP/env-vars $out
      exit
    '';
  });
in
pkgs.runCommand "compare-env-vars"
{ nativeBuildInputs = [ pkgs.diffoscope ]; } ''
  mkdir -p $out
  cp ${expand-response-params} $out/not-structured
  cp ${expand-response-params-structured} $out/structured
  chmod -R +w $out
  sort -o $out/not-structured{,}
  sort -o $out/structured{,}
  # remove hashes so diff works better
  sed 's|/nix/store/.\{33\}||g' -i $out/not-structured
  sed 's|/nix/store/.\{33\}||g' -i $out/structured
  diffoscope $out/not-structured $out/structured
''
```

```diff
--- /nix/store/2sjqiri60326s1s1icxrrg6a6km1yg4v-compare-env-vars/not-structured
+++ /nix/store/2sjqiri60326s1s1icxrrg6a6km1yg4v-compare-env-vars/structured
@@ -1,81 +1,31 @@
-"
-"
-"
-cp \$NIX_BUILD_TOP/env-vars \$out
-declare -x AR="ar"
-declare -x AS="as"
-declare -x CC="gcc"
 declare -x CONFIG_SHELL="bootstrap-tools/bin/bash"
-declare -x CXX="g++"
 declare -x HOME="/homeless-shelter"
-declare -x LD="ld"
-declare -x NIX_BINTOOLS="bootstrap-stage0-binutils-wrapper-"
-declare -x NIX_BINTOOLS_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu="1"
+declare -x NIX_ATTRS_JSON_FILE="/build/.attrs.json"
+declare -x NIX_ATTRS_SH_FILE="/build/.attrs.sh"
 declare -x NIX_BUILD_CORES="24"
 declare -x NIX_BUILD_TOP="/build"
-declare -x NIX_CC="bootstrap-stage1-gcc-wrapper-"
-declare -x NIX_CC_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu="1"
-declare -x NIX_CFLAGS_COMPILE=" -frandom-seed=vrdljgqgx3"
+declare -x NIX_CFLAGS_COMPILE=" -frandom-seed=l2xjh8xldn"
 declare -x NIX_ENFORCE_NO_NATIVE="1"
 declare -x NIX_ENFORCE_PURITY="1"
-declare -x NIX_HARDENING_ENABLE="fortify stackprotector pic strictoverflow format relro bindnow"
 declare -x NIX_INDENT_MAKE="1"
 declare -x NIX_LDFLAGS="-rpath expand-response-params/lib64 -rpath expand-response-params/lib "
 declare -x NIX_LOG_FD="2"
 declare -x NIX_SSL_CERT_FILE="/no-cert-file.crt"
 declare -x NIX_STORE="/nix/store"
-declare -x NM="nm"
-declare -x OBJDUMP="objdump"
 declare -x OLDPWD="/build"
-declare -x PATH="bootstrap-stage1-gcc-wrapper-/bin:bootstrap-tools/bin:bootstrap-stage0-binutils-wrapper-/bin:bootstrap-tools/bin"
+declare -x PATH="bootstrap-stage1-gcc-wrapper-/bin:bootstrap-stage0-binutils-wrapper-/bin:bootstrap-tools/bin"
 declare -x PWD="/build"
-declare -x RANLIB="ranlib"
-declare -x READELF="readelf"
 declare -x SHELL="bootstrap-tools/bin/bash"
 declare -x SHLVL="1"
 declare -x SOURCE_DATE_EPOCH="315532800"
 declare -x SSL_CERT_FILE="/no-cert-file.crt"
-declare -x STRIP="strip"
 declare -x TEMP="/build"
 declare -x TEMPDIR="/build"
 declare -x TERM="xterm-256color"
 declare -x TMP="/build"
 declare -x TMPDIR="/build"
 declare -x TZ="UTC"
 declare -x XDG_DATA_DIRS=""
-declare -x buildInputs=""
-declare -x buildPhase="dumpVars
-declare -x builder="bootstrap-tools/bin/bash"
-declare -x cmakeFlags=""
-declare -x configureFlags="--prefix=expand-response-params "
-declare -x depsBuildBuild=""
-declare -x depsBuildBuildPropagated=""
-declare -x depsBuildTarget=""
-declare -x depsBuildTargetPropagated=""
-declare -x depsHostHost=""
-declare -x depsHostHostPropagated=""
-declare -x depsTargetTarget=""
-declare -x depsTargetTargetPropagated=""
-declare -x doCheck=""
-declare -x doInstallCheck=""
-declare -x enableParallelBuilding="1"
-declare -x enableParallelChecking="1"
-declare -x installPhase="mkdir -p \$prefix/bin
 declare -x lt_cv_deplibs_check_method="pass_all"
-declare -x mesonFlags=""
-declare -x name="expand-response-params"
-declare -x nativeBuildInputs=""
 declare -x out="expand-response-params"
-declare -x outputs="out"
-declare -x patches=""
-declare -x propagatedBuildInputs=""
-declare -x propagatedNativeBuildInputs=""
 declare -x shell="bootstrap-tools/bin/bash"
-declare -x src="/build"
-declare -x stdenv="bootstrap-stage1-stdenv-linux"
-declare -x strictDeps="1"
-declare -x system="x86_64-linux"
-declare -x unpackPhase="cp \"\$src\" expand-response-params.c
-exit
-mv expand-response-params \$prefix/bin/
-src=\$PWD
```
