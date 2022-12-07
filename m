From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Wed, 07 Dec 2022 04:34:53 +0000
Message-ID: <175649.c1340361408@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1340361408
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build ".#stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.__bootPackages.stdenv.cc.bintools"`

with this patch applied
```diff
diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 1de93a9f3fd..b24953bf8cd 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -48,6 +48,7 @@ let
     };
 
     structuredAttrsByDefault = mkMassRebuild {
+      default = true;
       feature = "set `__structuredAttrs` to true by default";
     };
```
```diff
--- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-
+++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-
│   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/bin
├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/bin
│ │   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/bin/ld
│ ├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/bin/ld
│ │ @@ -1,44 +1,44 @@
│ │ +#! @shell@
│ │ -#! /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin/bash
│ │  set -eu -o pipefail +o posix
│ │  shopt -s nullglob
│ │  
│ │  if (( "${NIX_DEBUG:-0}" >= 7 )); then
│ │      set -x
│ │  fi
│ │  
│ │  path_backup="$PATH"
│ │  
│ │  # phase separation makes this look useless
│ │  # shellcheck disable=SC2157
│ │ +if [ -n "@coreutils_bin@" ]; then
│ │ +    PATH="@coreutils_bin@/bin"
│ │ -if [ -n "/nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools" ]; then
│ │ -    PATH="/nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin"
│ │  fi
│ │  
│ │ +source /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/utils.bash
│ │ -source /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/utils.bash
│ │  
│ │ +if [ -z "${NIX_BINTOOLS_WRAPPER_FLAGS_SET_@suffixSalt@:-}" ]; then
│ │ +    source /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/add-flags.sh
│ │ -if [ -z "${NIX_BINTOOLS_WRAPPER_FLAGS_SET_x86_64_unknown_linux_gnu:-}" ]; then
│ │ -    source /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/add-flags.sh
│ │  fi
│ │  
│ │  
│ │  # Optionally filter out paths not refering to the store.
│ │  expandResponseParams "$@"
│ │  
│ │  # NIX_LINK_TYPE is set if ld has been called through our cc wrapper. We take
│ │  # advantage of this to avoid both recalculating it, and also repeating other
│ │  # processing cc wrapper has already done.
│ │ +if [[ -n "${NIX_LINK_TYPE_@suffixSalt@:-}" ]]; then
│ │ +    linkType=$NIX_LINK_TYPE_@suffixSalt@
│ │ -if [[ -n "${NIX_LINK_TYPE_x86_64_unknown_linux_gnu:-}" ]]; then
│ │ -    linkType=$NIX_LINK_TYPE_x86_64_unknown_linux_gnu
│ │  else
│ │      linkType=$(checkLinkType "${params[@]}")
│ │  fi
│ │  
│ │  if [[ "${NIX_ENFORCE_PURITY:-}" = 1 && -n "${NIX_STORE:-}"
│ │ +        && ( -z "$NIX_IGNORE_LD_THROUGH_GCC_@suffixSalt@" || -z "${NIX_LINK_TYPE_@suffixSalt@:-}" ) ]]; then
│ │ -        && ( -z "$NIX_IGNORE_LD_THROUGH_GCC_x86_64_unknown_linux_gnu" || -z "${NIX_LINK_TYPE_x86_64_unknown_linux_gnu:-}" ) ]]; then
│ │      rest=()
│ │      nParams=${#params[@]}
│ │      declare -i n=0
│ │  
│ │      while (( "$n" < "$nParams" )); do
│ │          p=${params[n]}
│ │          p2=${params[n+1]:-} # handle `p` being last one
│ │ @@ -68,37 +68,37 @@
│ │          n+=1
│ │      done
│ │      # Old bash empty array hack
│ │      params=(${rest+"${rest[@]}"})
│ │  fi
│ │  
│ │  
│ │ +source /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/add-hardening.sh
│ │ -source /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/add-hardening.sh
│ │  
│ │  extraAfter=()
│ │  extraBefore=(${hardeningLDFlags[@]+"${hardeningLDFlags[@]}"})
│ │  
│ │ +if [ -z "${NIX_LINK_TYPE_@suffixSalt@:-}" ]; then
│ │ +    extraAfter+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_@suffixSalt@))
│ │ +    extraBefore+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_BEFORE_@suffixSalt@))
│ │ -if [ -z "${NIX_LINK_TYPE_x86_64_unknown_linux_gnu:-}" ]; then
│ │ -    extraAfter+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_x86_64_unknown_linux_gnu))
│ │ -    extraBefore+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_BEFORE_x86_64_unknown_linux_gnu))
│ │  
│ │      # By adding dynamic linker to extraBefore we allow the users set their
│ │      # own dynamic linker as NIX_LD_FLAGS will override earlier set flags
│ │ +    if [[ "$linkType" == dynamic && -n "$NIX_DYNAMIC_LINKER_@suffixSalt@" ]]; then
│ │ +        extraBefore+=("-dynamic-linker" "$NIX_DYNAMIC_LINKER_@suffixSalt@")
│ │ -    if [[ "$linkType" == dynamic && -n "$NIX_DYNAMIC_LINKER_x86_64_unknown_linux_gnu" ]]; then
│ │ -        extraBefore+=("-dynamic-linker" "$NIX_DYNAMIC_LINKER_x86_64_unknown_linux_gnu")
│ │      fi
│ │  fi
│ │  
│ │ +extraAfter+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_AFTER_@suffixSalt@))
│ │ -extraAfter+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_AFTER_x86_64_unknown_linux_gnu))
│ │  
│ │  # These flags *must not* be pulled up to -Wl, flags, so they can't go in
│ │  # add-flags.sh. They must always be set, so must not be disabled by
│ │  # NIX_LDFLAGS_SET.
│ │ +if [ -e /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/add-local-ldflags-before.sh ]; then
│ │ +    source /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/add-local-ldflags-before.sh
│ │ -if [ -e /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/add-local-ldflags-before.sh ]; then
│ │ -    source /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/add-local-ldflags-before.sh
│ │  fi
│ │  
│ │  
│ │  # Three tasks:
│ │  #
│ │  #   1. Find all -L... switches for rpath
│ │  #
│ │ @@ -108,17 +108,17 @@
│ │  declare -a libDirs
│ │  declare -A libs
│ │  declare -i relocatable=0 link32=0
│ │  
│ │  linkerOutput="a.out"
│ │  
│ │  if
│ │ +    [ "$NIX_DONT_SET_RPATH_@suffixSalt@" != 1 ] \
│ │ +        || [ "$NIX_SET_BUILD_ID_@suffixSalt@" = 1 ] \
│ │ +        || [ -e /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/dynamic-linker-m32 ]
│ │ -    [ "$NIX_DONT_SET_RPATH_x86_64_unknown_linux_gnu" != 1 ] \
│ │ -        || [ "$NIX_SET_BUILD_ID_x86_64_unknown_linux_gnu" = 1 ] \
│ │ -        || [ -e /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/dynamic-linker-m32 ]
│ │  then
│ │      prev=
│ │      # Old bash thinks empty arrays are undefined, ugh.
│ │      for p in \
│ │          ${extraBefore+"${extraBefore[@]}"} \
│ │          ${params+"${params[@]}"} \
│ │          ${extraAfter+"${extraAfter[@]}"}
│ │ @@ -176,25 +176,25 @@
│ │              ;;
│ │          *)
│ │              ;;
│ │      esac
│ │      prev="$p"
│ │  done
│ │  
│ │ +if [[ "$link32" == "1" && "$linkType" == dynamic && -e "/nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/dynamic-linker-m32" ]]; then
│ │ -if [[ "$link32" == "1" && "$linkType" == dynamic && -e "/nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/dynamic-linker-m32" ]]; then
│ │      # We have an alternate 32-bit linker and we're producing a 32-bit ELF, let's
│ │      # use it.
│ │      extraAfter+=(
│ │          '-dynamic-linker'
│ │ +        "$(< /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/dynamic-linker-m32)"
│ │ -        "$(< /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/dynamic-linker-m32)"
│ │      )
│ │  fi
│ │  
│ │  # Add all used dynamic libraries to the rpath.
│ │ +if [[ "$NIX_DONT_SET_RPATH_@suffixSalt@" != 1 && "$linkType" != static-pie ]]; then
│ │ -if [[ "$NIX_DONT_SET_RPATH_x86_64_unknown_linux_gnu" != 1 && "$linkType" != static-pie ]]; then
│ │      # For each directory in the library search path (-L...),
│ │      # see if it contains a dynamic library used by a -l... flag.  If
│ │      # so, add the directory to the rpath.
│ │      # It's important to add the rpath in the order of -L..., so
│ │      # the link time chosen objects will be those of runtime linking.
│ │      declare -A rpaths
│ │      for dir in ${libDirs+"${libDirs[@]}"}; do
│ │ @@ -228,15 +228,15 @@
│ │  # usually want it (on Darwin) even if DONT_SET_RPATH is set.
│ │  if [ -n "${NIX_COREFOUNDATION_RPATH:-}" ]; then
│ │    extraAfter+=(-rpath $NIX_COREFOUNDATION_RPATH)
│ │  fi
│ │  
│ │  # Only add --build-id if this is a final link. FIXME: should build gcc
│ │  # with --enable-linker-build-id instead?
│ │ +if [ "$NIX_SET_BUILD_ID_@suffixSalt@" = 1 ] && ! (( "$relocatable" )); then
│ │ -if [ "$NIX_SET_BUILD_ID_x86_64_unknown_linux_gnu" = 1 ] && ! (( "$relocatable" )); then
│ │      extraAfter+=(--build-id)
│ │  fi
│ │  
│ │  
│ │  # Optionally print debug info.
│ │  if (( "${NIX_DEBUG:-0}" >= 1 )); then
│ │      # Old bash workaround, see above.
│ │ @@ -251,10 +251,10 @@
│ │  PATH="$path_backup"
│ │  # Old bash workaround, see above.
│ │  /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin/ld \
│ │      ${extraBefore+"${extraBefore[@]}"} \
│ │      ${params+"${params[@]}"} \
│ │      ${extraAfter+"${extraAfter[@]}"}
│ │  
│ │ +if [ -e "/nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/post-link-hook" ]; then
│ │ +    source /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/post-link-hook
│ │ -if [ -e "/nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/post-link-hook" ]; then
│ │ -    source /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/post-link-hook
│ │  fi
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │  
│ │ │ +  Size: 9388      	Blocks: 9          IO Block: 9728   regular file
│ │ │ -  Size: 9717      	Blocks: 9          IO Block: 9728   regular file
│ │ │  Device: 0,27	Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │  
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/bin/strip
│ ├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/bin/strip
│ │ @@ -1,4 +1,4 @@
│ │ +#! @shell@
│ │ -#! /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin/bash
│ │  # shellcheck shell=bash
│ │  
│ │  exec /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin/strip --enable-deterministic-archives "$@"
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │  
│ │ │ +  Size: 148       	Blocks: 9          IO Block: 512    regular file
│ │ │ -  Size: 209       	Blocks: 9          IO Block: 512    regular file
│ │ │  Device: 0,27	Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │  
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support
├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support
│ │   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/add-flags.sh
│ ├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/add-flags.sh
│ │ @@ -18,20 +18,20 @@
│ │  for var in "${var_templates_list[@]}"; do
│ │      mangleVarList "$var" ${role_suffixes[@]+"${role_suffixes[@]}"}
│ │  done
│ │  for var in "${var_templates_bool[@]}"; do
│ │      mangleVarBool "$var" ${role_suffixes[@]+"${role_suffixes[@]}"}
│ │  done
│ │  
│ │ +if [ -e /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/libc-ldflags ]; then
│ │ +    NIX_LDFLAGS_@suffixSalt@+=" $(< /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/libc-ldflags)"
│ │ -if [ -e /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/libc-ldflags ]; then
│ │ -    NIX_LDFLAGS_x86_64_unknown_linux_gnu+=" $(< /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/libc-ldflags)"
│ │  fi
│ │  
│ │ +if [ -z "$NIX_DYNAMIC_LINKER_@suffixSalt@" ] && [ -e /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/ld-set-dynamic-linker ]; then
│ │ +    NIX_DYNAMIC_LINKER_@suffixSalt@="$(< /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/dynamic-linker)"
│ │ -if [ -z "$NIX_DYNAMIC_LINKER_x86_64_unknown_linux_gnu" ] && [ -e /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/ld-set-dynamic-linker ]; then
│ │ -    NIX_DYNAMIC_LINKER_x86_64_unknown_linux_gnu="$(< /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/dynamic-linker)"
│ │  fi
│ │  
│ │ +if [ -e /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/libc-ldflags-before ]; then
│ │ +    NIX_LDFLAGS_BEFORE_@suffixSalt@="$(< /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/libc-ldflags-before) $NIX_LDFLAGS_BEFORE_@suffixSalt@"
│ │ -if [ -e /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/libc-ldflags-before ]; then
│ │ -    NIX_LDFLAGS_BEFORE_x86_64_unknown_linux_gnu="$(< /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/libc-ldflags-before) $NIX_LDFLAGS_BEFORE_x86_64_unknown_linux_gnu"
│ │  fi
│ │  
│ │ +export NIX_BINTOOLS_WRAPPER_FLAGS_SET_@suffixSalt@=1
│ │ -export NIX_BINTOOLS_WRAPPER_FLAGS_SET_x86_64_unknown_linux_gnu=1
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │  
│ │ │ +  Size: 1494      	Blocks: 9          IO Block: 1536   regular file
│ │ │ -  Size: 1566      	Blocks: 9          IO Block: 2048   regular file
│ │ │  Device: 0,27	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │  
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/add-hardening.sh
│ ├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/add-hardening.sh
│ │ @@ -1,15 +1,15 @@
│ │  declare -a hardeningLDFlags=()
│ │  
│ │  declare -A hardeningEnableMap=()
│ │  
│ │  # Intentionally word-split in case 'NIX_HARDENING_ENABLE' is defined in Nix. The
│ │  # array expansion also prevents undefined variables from causing trouble with
│ │  # `set -u`.
│ │ +for flag in ${NIX_HARDENING_ENABLE_@suffixSalt@-}; do
│ │ -for flag in ${NIX_HARDENING_ENABLE_x86_64_unknown_linux_gnu-}; do
│ │    hardeningEnableMap["$flag"]=1
│ │  done
│ │  
│ │  # Remove unsupported flags.
│ │  for flag in ; do
│ │    unset -v "hardeningEnableMap[$flag]"
│ │  done
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │  
│ │ │ +  Size: 1856      	Blocks: 9          IO Block: 2048   regular file
│ │ │ -  Size: 1868      	Blocks: 9          IO Block: 2048   regular file
│ │ │  Device: 0,27	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │  
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/dynamic-linker
│ ├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/dynamic-linker
│ │ @@ -1 +1 @@
│ │ +/nix/store/vgvazzjypl3rbxinzim66y4da4s2023q-bootstrap-stage0-glibc-bootstrap/lib/ld-linux-x86-64.so.2
│ │ -/nix/store/iyvns880xdvm8viysxb6w2y2ydm618gk-bootstrap-stage0-glibc-bootstrap/lib/ld-linux-x86-64.so.2
│ │   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/libc-ldflags
│ ├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/libc-ldflags
│ │ @@ -1 +1 @@
│ │ +-L/nix/store/vgvazzjypl3rbxinzim66y4da4s2023q-bootstrap-stage0-glibc-bootstrap/lib 
│ │ --L/nix/store/iyvns880xdvm8viysxb6w2y2ydm618gk-bootstrap-stage0-glibc-bootstrap/lib
│ │   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/orig-libc
│ ├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/orig-libc
│ │ @@ -1 +1 @@
│ │ +/nix/store/vgvazzjypl3rbxinzim66y4da4s2023q-bootstrap-stage0-glibc-bootstrap
│ │ -/nix/store/iyvns880xdvm8viysxb6w2y2ydm618gk-bootstrap-stage0-glibc-bootstrap
│ │   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/orig-libc-dev
│ ├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/orig-libc-dev
│ │ @@ -1 +1 @@
│ │ +/nix/store/vgvazzjypl3rbxinzim66y4da4s2023q-bootstrap-stage0-glibc-bootstrap
│ │ -/nix/store/iyvns880xdvm8viysxb6w2y2ydm618gk-bootstrap-stage0-glibc-bootstrap
│ │   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/propagated-user-env-packages
│ ├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/propagated-user-env-packages
│ │ @@ -1 +1 @@
│ │ +/nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools /nix/store/vgvazzjypl3rbxinzim66y4da4s2023q-bootstrap-stage0-glibc-bootstrap 
│ │ -/nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools /nix/store/iyvns880xdvm8viysxb6w2y2ydm618gk-bootstrap-stage0-glibc-bootstrap
│ │   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/setup-hook
│ ├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/setup-hook
│ │ @@ -13,15 +13,15 @@
│ │          0)
│ │              role_post=''
│ │              ;;
│ │          1)
│ │              role_post='_FOR_TARGET'
│ │              ;;
│ │          *)
│ │ +            echo "@name@: used as improper sort of dependency" >&2
│ │ -            echo "bootstrap-stage0-binutils-wrapper-: used as improper sort of dependency" >&2
│ │              return 1
│ │              ;;
│ │      esac
│ │  }
│ │  
│ │  # `hostOffset` describes how the host platform of the package is slid relative
│ │  # to the depending package. `targetOffset` likewise describes the target
│ │ @@ -46,29 +46,29 @@
│ │      getRole "$depHostOffset"
│ │  }
│ │  function getTargetRoleEnvHook() {
│ │      getRole "$depTargetOffset"
│ │  }
│ │  
│ │  # This variant is inteneded specifically for code-prodocing tool wrapper scripts
│ │ +# `NIX_@wrapperName@_TARGET_*_@suffixSalt@` tracks this (needs to be an exported
│ │ -# `NIX_BINTOOLS_WRAPPER_TARGET_*_x86_64_unknown_linux_gnu` tracks this (needs to be an exported
│ │  # env var so can't use fancier data structures).
│ │  function getTargetRoleWrapper() {
│ │      case $targetOffset in
│ │          -1)
│ │ +            export NIX_@wrapperName@_TARGET_BUILD_@suffixSalt@=1
│ │ -            export NIX_BINTOOLS_WRAPPER_TARGET_BUILD_x86_64_unknown_linux_gnu=1
│ │              ;;
│ │          0)
│ │ +            export NIX_@wrapperName@_TARGET_HOST_@suffixSalt@=1
│ │ -            export NIX_BINTOOLS_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu=1
│ │              ;;
│ │          1)
│ │ +            export NIX_@wrapperName@_TARGET_TARGET_@suffixSalt@=1
│ │ -            export NIX_BINTOOLS_WRAPPER_TARGET_TARGET_x86_64_unknown_linux_gnu=1
│ │              ;;
│ │          *)
│ │ +            echo "@name@: used as improper sort of dependency" >&2
│ │ -            echo "bootstrap-stage0-binutils-wrapper-: used as improper sort of dependency" >&2
│ │              return 1
│ │              ;;
│ │      esac
│ │  }
│ │  # Binutils Wrapper hygiene
│ │  #
│ │  # See comments in cc-wrapper's setup hook. This works exactly the same way.
│ │ @@ -103,31 +103,31 @@
│ │  # See ../setup-hooks/role.bash
│ │  getTargetRole
│ │  getTargetRoleWrapper
│ │  
│ │  addEnvHooks "$targetOffset" bintoolsWrapper_addLDVars
│ │  
│ │  # shellcheck disable=SC2157
│ │ +if [ -n "@bintools_bin@" ]; then
│ │ +    addToSearchPath _PATH @bintools_bin@/bin
│ │ -if [ -n "/nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools" ]; then
│ │ -    addToSearchPath _PATH /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin
│ │  fi
│ │  
│ │  # shellcheck disable=SC2157
│ │ +if [ -n "@libc_bin@" ]; then
│ │ +    addToSearchPath _PATH @libc_bin@/bin
│ │ -if [ -n "/nix/store/iyvns880xdvm8viysxb6w2y2ydm618gk-bootstrap-stage0-glibc-bootstrap" ]; then
│ │ -    addToSearchPath _PATH /nix/store/iyvns880xdvm8viysxb6w2y2ydm618gk-bootstrap-stage0-glibc-bootstrap/bin
│ │  fi
│ │  
│ │  # shellcheck disable=SC2157
│ │ +if [ -n "@coreutils_bin@" ]; then
│ │ +    addToSearchPath _PATH @coreutils_bin@/bin
│ │ -if [ -n "/nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools" ]; then
│ │ -    addToSearchPath _PATH /nix/store/p4s4jf7aq6v6z9iazll1aiqwb34aqxq9-bootstrap-tools/bin
│ │  fi
│ │  
│ │  # Export tool environment variables so various build systems use the right ones.
│ │  
│ │ +export NIX_BINTOOLS${role_post}=/nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-
│ │ -export NIX_BINTOOLS${role_post}=/nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-
│ │  
│ │  for cmd in \
│ │      ar as ld nm objcopy objdump readelf ranlib strip strings size windres
│ │  do
│ │      if
│ │          PATH=$_PATH type -p "@targetPrefix@${cmd}" > /dev/null
│ │      then
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │  
│ │ │ +  Size: 4419      	Blocks: 9          IO Block: 4608   regular file
│ │ │ -  Size: 4845      	Blocks: 9          IO Block: 5120   regular file
│ │ │  Device: 0,27	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │  
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │   --- /nix/store/995296v5ifrgnwwy70a1iwm5gkfaqxhz-bootstrap-stage0-binutils-wrapper-/nix-support/utils.bash
│ ├── +++ /nix/store/lrryq5vsixj51zj559xw8agz1krzq1vc-bootstrap-stage0-binutils-wrapper-/nix-support/utils.bash
│ │ @@ -1,30 +1,30 @@
│ │  # Accumulate suffixes for taking in the right input parameters with the `mangle*`
│ │  # functions below. See setup-hook for details.
│ │  accumulateRoles() {
│ │      declare -ga role_suffixes=()
│ │ +    if [ "${NIX_@wrapperName@_TARGET_BUILD_@suffixSalt@:-}" ]; then
│ │ -    if [ "${NIX_BINTOOLS_WRAPPER_TARGET_BUILD_x86_64_unknown_linux_gnu:-}" ]; then
│ │          role_suffixes+=('_FOR_BUILD')
│ │      fi
│ │ +    if [ "${NIX_@wrapperName@_TARGET_HOST_@suffixSalt@:-}" ]; then
│ │ -    if [ "${NIX_BINTOOLS_WRAPPER_TARGET_HOST_x86_64_unknown_linux_gnu:-}" ]; then
│ │          role_suffixes+=('')
│ │      fi
│ │ +    if [ "${NIX_@wrapperName@_TARGET_TARGET_@suffixSalt@:-}" ]; then
│ │ -    if [ "${NIX_BINTOOLS_WRAPPER_TARGET_TARGET_x86_64_unknown_linux_gnu:-}" ]; then
│ │          role_suffixes+=('_FOR_TARGET')
│ │      fi
│ │  }
│ │  
│ │  mangleVarListGeneric() {
│ │      local sep="$1"
│ │      shift
│ │      local var="$1"
│ │      shift
│ │      local -a role_suffixes=("$@")
│ │  
│ │ +    local outputVar="${var}_@suffixSalt@"
│ │ -    local outputVar="${var}_x86_64_unknown_linux_gnu"
│ │      declare -gx "$outputVar"+=''
│ │      # For each role we serve, we accumulate the input parameters into our own
│ │      # cc-wrapper-derivation-specific environment variables.
│ │      for suffix in "${role_suffixes[@]}"; do
│ │          local inputVar="${var}${suffix}"
│ │          if [ -v "$inputVar" ]; then
│ │              export "${outputVar}+=${!outputVar:+$sep}${!inputVar}"
│ │ @@ -37,15 +37,15 @@
│ │  }
│ │  
│ │  mangleVarBool() {
│ │      local var="$1"
│ │      shift
│ │      local -a role_suffixes=("$@")
│ │  
│ │ +    local outputVar="${var}_@suffixSalt@"
│ │ -    local outputVar="${var}_x86_64_unknown_linux_gnu"
│ │      declare -gxi "${outputVar}+=0"
│ │      for suffix in "${role_suffixes[@]}"; do
│ │          local inputVar="${var}${suffix}"
│ │          if [ -v "$inputVar" ]; then
│ │              # "1" in the end makes `let` return success error code when
│ │              # expression itself evaluates to zero.
│ │              # We don't use `|| true` because that would silence actual
│ │ @@ -59,15 +59,15 @@
│ │  # and the value differs in these roles then the request is impossible to
│ │  # satisfy and we abort immediately.
│ │  mangleVarSingle() {
│ │      local var="$1"
│ │      shift
│ │      local -a role_suffixes=("$@")
│ │  
│ │ +    local outputVar="${var}_@suffixSalt@"
│ │ -    local outputVar="${var}_x86_64_unknown_linux_gnu"
│ │      for suffix in "${role_suffixes[@]}"; do
│ │          local inputVar="${var}${suffix}"
│ │          if [ -v "$inputVar" ]; then
│ │              if [ -v "$outputVar" ]; then
│ │                  if [ "${!outputVar}" != "${!inputVar}" ]; then
│ │                      {
│ │                          echo "Multiple conflicting values defined for $outputVar"
│ │ @@ -116,18 +116,18 @@
│ │  expandResponseParams() {
│ │      declare -ga params=("$@")
│ │      local arg
│ │      for arg in "$@"; do
│ │          if [[ "$arg" == @* ]]; then
│ │              # phase separation makes this look useless
│ │              # shellcheck disable=SC2157
│ │ +            if [ -x "@expandResponseParams@" ]; then
│ │ -            if [ -x "/bin/expand-response-params" ]; then
│ │                  # params is used by caller
│ │                  #shellcheck disable=SC2034
│ │ +                readarray -d '' params < <("@expandResponseParams@" "$@")
│ │ -                readarray -d '' params < <("/bin/expand-response-params" "$@")
│ │                  return 0
│ │              fi
│ │          fi
│ │      done
│ │  }
│ │  
│ │  checkLinkType() {
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │  
│ │ │ +  Size: 4836      	Blocks: 9          IO Block: 5120   regular file
│ │ │ -  Size: 4927      	Blocks: 9          IO Block: 5120   regular file
│ │ │  Device: 0,27	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │  
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
@...@ not substituted
