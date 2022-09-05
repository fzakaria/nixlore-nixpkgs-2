From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Mon, 05 Sep 2022 13:37:38 +0000
Message-ID: <177952.c1237044806@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-1237044806
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this
```sh
export NIX_LDFLAGS="-rpath $(escapeString "$1/lib") ${NIX_LDFLAGS-}"
```
so much prettier than this
```sh
export NIX_LDFLAGS="-rpath $(printf '%q' "$1/lib") ${NIX_LDFLAGS-}"
```
to justify adding a library function `escapeString`?
probably no

_addRpathPrefix: escapeString vs printf '%q'
```sh
# backslash-escape a string
escapeString() {
    printf '%q' "$1"
}

# Add $1/lib* into rpaths.
# The function is used in multiple-outputs.sh hook,
# so it is defined here but tried after the hook.
_addRpathPrefix() {
    if [ "${NIX_NO_SELF_RPATH:-0}" != 1 ]; then
        export NIX_LDFLAGS="-rpath $(escapeString "$1/lib") ${NIX_LDFLAGS-}"
        if [ -n "${NIX_LIB64_IN_SELF_RPATH:-}" ]; then
            export NIX_LDFLAGS="-rpath $(escapeString "$1/lib64") ${NIX_LDFLAGS-}"
        fi
        if [ -n "${NIX_LIB32_IN_SELF_RPATH:-}" ]; then
            export NIX_LDFLAGS="-rpath $(escapeString "$1/lib32") ${NIX_LDFLAGS-}"
        fi
    fi
}
```
```sh
# printf '%q'

# Add $1/lib* into rpaths.
# The function is used in multiple-outputs.sh hook,
# so it is defined here but tried after the hook.
_addRpathPrefix() {
    if [ "${NIX_NO_SELF_RPATH:-0}" != 1 ]; then
        export NIX_LDFLAGS="-rpath $(printf '%q' "$1/lib") ${NIX_LDFLAGS-}"
        if [ -n "${NIX_LIB64_IN_SELF_RPATH:-}" ]; then
            export NIX_LDFLAGS="-rpath $(printf '%q' "$1/lib64") ${NIX_LDFLAGS-}"
        fi
        if [ -n "${NIX_LIB32_IN_SELF_RPATH:-}" ]; then
            export NIX_LDFLAGS="-rpath $(printf '%q' "$1/lib32") ${NIX_LDFLAGS-}"
        fi
    fi
}
```
we need to escape strings in a few other places too
```
nixpkgs $ grep -r -E 'export NIX_.*FLAGS='
pkgs/games/ultrastardx/default.nix:      export NIX_LDFLAGS="$NIX_LDFLAGS ${items}"
pkgs/games/gargoyle/default.nix:    export NIX_LDFLAGS="$NIX_LDFLAGS -rpath $out/libexec/gargoyle"
pkgs/games/speed-dreams/default.nix:    export NIX_LDFLAGS="$NIX_LDFLAGS -L$(echo $PWD/lib*/games/speed-dreams*/lib) -lexpat"
pkgs/misc/cups/drivers/cnijfilter2/default.nix:    export NIX_LDFLAGS="$NIX_LDFLAGS -L$out/lib"
pkgs/stdenv/generic/setup.sh:        export NIX_LDFLAGS="-rpath $1/lib ${NIX_LDFLAGS-}"
pkgs/stdenv/generic/setup.sh:            export NIX_LDFLAGS="-rpath $1/lib64 ${NIX_LDFLAGS-}"
pkgs/stdenv/generic/setup.sh:            export NIX_LDFLAGS="-rpath $1/lib32 ${NIX_LDFLAGS-}"
pkgs/os-specific/linux/fbterm/default.nix:    export NIX_LDFLAGS="$NIX_LDFLAGS -lfreetype"
pkgs/os-specific/linux/iptables/default.nix:    export NIX_LDFLAGS="$NIX_LDFLAGS -lmnl -lnftnl"
pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix:    export NIX_LDFLAGS='-L/usr/lib -L/usr/lib32'
pkgs/build-support/build-fhs-userenv/env.nix:    export NIX_LDFLAGS='-L/usr/lib -L/usr/lib32'
pkgs/development/libraries/memstream/setup-hook.sh:  export NIX_LDFLAGS="${NIX_LDFLAGS-}${NIX_LDFLAGS:+ }-lmemstream";
pkgs/development/libraries/memorymapping/setup-hook.sh:  export NIX_LDFLAGS="${NIX_LDFLAGS-}${NIX_LDFLAGS:+ }-lmemorymapping";
pkgs/development/libraries/sqlite/default.nix:    export NIX_LDFLAGS="$NIX_LDFLAGS -lm"
pkgs/development/libraries/fltk/common.nix:    export NIX_LDFLAGS="$NIX_LDFLAGS -undefined dynamic_lookup"
pkgs/development/lisp-modules/define-package.nix:    echo "export NIX_LDFLAGS='$NIX_LDFLAGS'\"\''${NIX_LDFLAGS:+ \$NIX_LDFLAGS}\"" >> "$config_script"
pkgs/development/lisp-modules/quicklisp-to-nix-overrides.nix:        export NIX_LDFLAGS="$NIX_LDFLAGS -L${pkgs.libmysqlclient}/lib/mysql"
pkgs/development/compilers/gcc/common/pre-configure.nix:  export NIX_LDFLAGS=`echo $NIX_LDFLAGS | sed -e s~$prefix/lib~$prefix/lib/amd64~g`
pkgs/applications/misc/eaglemode/default.nix:    export NIX_LDFLAGS="$NIX_LDFLAGS -lXxf86vm -lXext -lXinerama"
pkgs/applications/misc/yate/default.nix:      export NIX_LDFLAGS="-L$TMP/yate $NIX_LDFLAGS"
pkgs/applications/science/physics/crystfel/default.nix:      export NIX_LDFLAGS="-L${gfortran.cc}/lib64 -L${gfortran.cc}/lib $NIX_LDFLAGS";
pkgs/applications/emulators/wine/setup-hook-darwin.sh:    export NIX_LDFLAGS=""
pkgs/applications/graphics/freecad/default.nix:    export NIX_LDFLAGS="-L${gfortran.cc}/lib64 -L${gfortran.cc}/lib $NIX_LDFLAGS";
pkgs/applications/editors/vim/plugins/overrides.nix:          export NIX_LDFLAGS="-F${CoreFoundation}/Library/Frameworks -framework CoreFoundation $NIX_LDFLAGS"
```
