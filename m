From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Tue, 06 Sep 2022 12:29:48 +0000
Message-ID: <177952.c1238084715@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-1238084715
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

another possible solution:
[urlencode](https://rosettacode.org/wiki/URL_encoding#Bash) `/tmp/yes space` as `file:///tmp/yes%20space`
this makes for-loops easier

urlencode + urldecode in bash
```sh
#!/usr/bin/env bash

# encode special characters per RFC 3986
urlencodeString() {
    local LC_ALL=C # loop bytes, not characters
    local c i n=${#1}
    for (( i=0; i<n; i++ )); do
        c="${1:i:1}"
        case "$c" in
            [[:alnum:].~_-]) printf '%s' "$c" ;;
            *) printf '%%%02x' "'$c" ;;
        esac
    done
}

# decode special characters per RFC 3986
urldecodeString() {
    echo -e "${1//%/\\x}";
}

# urldecodeString in HTML5 variant: decode plus to space
urldecodeStringPlus() {
    : "${1//+/ }"
    echo -e "${_//%/\\x}"
}

# debug
#urlencodeString " -+-ä-ö-ü"
#echo " -+-ä-ö-ü" | hexdump -C
#urldecodeString "%20-%2b-%c3%a4-%c3%b6-%c3%bc" | hexdump -C

# test
[[ $(urlencodeString " -+-ä-ö-ü") == "%20-%2b-%c3%a4-%c3%b6-%c3%bc" ]] || { echo error in urlencodeString; exit 1; }
[[ $(urldecodeString "%20-%2b-%c3%a4-%c3%b6-%c3%bc") == " -+-ä-ö-ü" ]] || { echo error in urldecodeString; exit 1; }
```
> I don't think quoting achieves the intended goal

true. this is easy to test:
```sh
nix-shell -E 'with import <nixpkgs> {}; pkgs.mkShell {}'

echo 'int main() { return 0; }' >main.c

NIX_LDFLAGS="-rpath /tmp/no-space/outputs/out/lib" gcc main.c && echo ok
# ok

NIX_LDFLAGS="-rpath /tmp/yes space/outputs/out/lib" gcc main.c && echo ok
# ld: cannot find space/outputs/out/lib: No such file or directory

NIX_LDFLAGS="-rpath '/tmp/yes space/outputs/out/lib'" gcc main.c && echo ok
# ld: cannot find space/outputs/out/lib': No such file or directory

NIX_LDFLAGS="-rpath /tmp/yes\\ space/outputs/out/lib" gcc main.c && echo ok
# ld: cannot find space/outputs/out/lib: No such file or directory
```
**where is `NIX_LDFLAGS` parsed?**

[pkgs/build-support/cc-wrapper/cc-wrapper.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/cc-wrapper.sh)
```sh
    for i in $(filterRpathFlags "$linkType" $NIX_LDFLAGS_@suffixSalt@); do
        if [ "${i:0:3}" = -L/ ]; then
            extraAfter+=("$i")
        else
            extraAfter+=("-Wl,$i")
        fi
    done
```
could be changed to
```sh
    for i in $(filterRpathFlags "$linkType" $NIX_LDFLAGS_@suffixSalt@); do
        if [ "${i:0:3}" = -L/ ]; then
            extraAfter+=("$i")
        elif [ "${i:0:10}" = -Lfile:/// ]; then
            extraAfter+=("-L$(urldecodeString "${i:9}")")
        elif [ "${i:0:8}" = file:/// ]; then
            extraAfter+=("-Wl,$(urldecodeString "${i:7}")")
        else
            extraAfter+=("-Wl,$i")
        fi
    done
```
i patched `cc-wrapper.sh` = `$(which gcc)` with my [writable-nix-store](https://discourse.nixos.org/t/writable-nix-store/18964)
so now this works
```sh
NIX_LDFLAGS="-rpath file:///tmp/yes%20space/outputs/out/lib" gcc main.c
```
**where is `NIX_LDFLAGS` modified?**
```
nixpkgs $ find pkgs/ -type f -print0 | xargs -0 grep -w \$NIX_LDFLAGS | grep -v NIX_LDFLAGS=
pkgs/stdenv/generic/setup.sh:    for flag in $NIX_LDFLAGS; do
pkgs/tools/system/plan9port/default.nix:    LDFLAGS='$(for f in $NIX_LDFLAGS; do echo "-Wl,$f"; done | xargs echo)'
pkgs/tools/graphics/snapdragon-profiler/default.nix:      --suffix LD_LIBRARY_PATH : $(echo $NIX_LDFLAGS | sed 's/ -L/:/g;s/ -rpath /:/g;s/-rpath //') \
pkgs/build-support/build-bazel-package/default.nix:      for flag in $NIX_LDFLAGS; do
pkgs/development/tools/build-managers/bazel/bazel_5/default.nix:        eval set -- "$NIX_LDFLAGS"
pkgs/development/tools/build-managers/bazel/bazel_5/default.nix:      build --linkopt="-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --linkopt="-Wl,/g')"
pkgs/development/tools/build-managers/bazel/bazel_5/default.nix:      build --host_linkopt="-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --host_linkopt="-Wl,/g')"
pkgs/development/tools/build-managers/bazel/bazel_5/default.nix:          -e "/\$command \\\\$/a --linkopt=\"-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --linkopt=\"-Wl,/g')\" \\\\" \
pkgs/development/tools/build-managers/bazel/bazel_5/default.nix:          -e "/\$command \\\\$/a --host_linkopt=\"-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --host_linkopt=\"-Wl,/g')\" \\\\" \
pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:        eval set -- "$NIX_LDFLAGS"
pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:      build --linkopt="-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --linkopt="-Wl,/g')"
pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:      build --host_linkopt="-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --host_linkopt="-Wl,/g')"
pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:          -e "/\$command \\\\$/a --linkopt=\"-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --linkopt=\"-Wl,/g')\" \\\\" \
pkgs/development/tools/build-managers/bazel/bazel_4/default.nix:          -e "/\$command \\\\$/a --host_linkopt=\"-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --host_linkopt=\"-Wl,/g')\" \\\\" \
pkgs/development/tools/build-managers/bazel/bazel_3/default.nix:        eval set -- "$NIX_LDFLAGS"
pkgs/development/tools/build-managers/bazel/bazel_3/default.nix:      build --linkopt="-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --linkopt="-Wl,/g')"
pkgs/development/tools/build-managers/bazel/bazel_3/default.nix:      build --host_linkopt="-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --host_linkopt="-Wl,/g')"
pkgs/development/tools/build-managers/bazel/bazel_3/default.nix:          -e "/\$command \\\\$/a --linkopt=\"-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --linkopt=\"-Wl,/g')\" \\\\" \
pkgs/development/tools/build-managers/bazel/bazel_3/default.nix:          -e "/\$command \\\\$/a --host_linkopt=\"-Wl,$(echo $NIX_LDFLAGS | sed -e 's/ /" --host_linkopt=\"-Wl,/g')\" \\\\" \
pkgs/development/compilers/nim/nixbuild.patch:    searching $NIX_LDFLAGS at compile-time.
pkgs/development/compilers/fpc/lazarus.nix:    ldFlags = ''$(echo "$NIX_LDFLAGS" | sed -re 's/-rpath [^ ]+//g')'';
pkgs/applications/editors/supertux-editor/default.nix:      --suffix LD_LIBRARY_PATH : $(echo $NIX_LDFLAGS | sed 's/ -L/:/g;s/ -rpath /:/g;s/-rpath //')
```
pkgs/development/compilers/gcc/common/pre-configure.nix
```sh
  export NIX_LDFLAGS=`echo $NIX_LDFLAGS | sed -e s~$prefix/lib~$prefix/lib/amd64~g`
```
