From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Sat, 03 Sep 2022 09:30:57 +0000
Message-ID: <177952.c1236083638@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-1236083638
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[pkgs/stdenv/generic/setup.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh)

`_addRpathPrefix` assumes that `$1` is a nix store path = no need to escape or quote

```sh
# Add $1/lib* into rpaths.
# The function is used in multiple-outputs.sh hook,
# so it is defined here but tried after the hook.
_addRpathPrefix() {
    if [ "${NIX_NO_SELF_RPATH:-0}" != 1 ]; then
        export NIX_LDFLAGS="-rpath $1/lib ${NIX_LDFLAGS-}"
        if [ -n "${NIX_LIB64_IN_SELF_RPATH:-}" ]; then
            export NIX_LDFLAGS="-rpath $1/lib64 ${NIX_LDFLAGS-}"
        fi
        if [ -n "${NIX_LIB32_IN_SELF_RPATH:-}" ]; then
            export NIX_LDFLAGS="-rpath $1/lib32 ${NIX_LDFLAGS-}"
        fi
    fi
}
```

also called from
[pkgs/build-support/setup-hooks/multiple-outputs.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/multiple-outputs.sh)

**possible solution**

https://stackoverflow.com/questions/70822095/bash-equivalent-of-pythons-shlex-quote

```sh
_addRpathPrefix() {
    quoted_path="${1@Q}"
    echo "quoted_path=$quoted_path"

    escaped_path="$(printf '%q' "$1")"
    echo "escaped_path=$escaped_path"
}

_addRpathPrefix "/tmp/yes space"
# quoted_path='/tmp/yes space'
# escaped_path=/tmp/yes\ space

_addRpathPrefix "/tmp/no-space"
# quoted_path='/tmp/no-space'
# escaped_path=/tmp/no-space
```
