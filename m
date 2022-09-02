From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: c++ not working in mkShell with spaces in paths
Date: Fri, 02 Sep 2022 18:46:53 +0000
Message-ID: <177952.c1235806366@nixpkgs.nixlore.dev>
In-Reply-To: <177952@nixpkgs.nixlore.dev>
References: <177952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177952#issuecomment-1235806366
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, its a bug in `nix develop`, works with `nix-shell`
```sh
cd /tmp
mkdir "yes space"
cd "yes space"
cat >flake.nix <<EOF
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs?rev=1829c5b002d128c9c94f43d8b11c0added3863eb";
  outputs = { self, nixpkgs }:
    let pkgs = import nixpkgs { system = "x86_64-linux"; }; in
    { devShell.x86_64-linux = pkgs.mkShell { }; };
}
EOF
echo 'int main() { return 0; }' >main.cc

nix develop

g++ main.cc
# ld: cannot find space/outputs/out/lib64: No such file or directory

env | grep outputs/out/lib64
# NIX_LDFLAGS=-rpath /tmp/yes space/outputs/out/lib64 -rpath /tmp/yes space/outputs/out/lib

echo $NIX_LDFLAGS
# -rpath /tmp/yes space/outputs/out/lib64 -rpath /tmp/yes space/outputs/out/lib

exit

nix-shell -E 'with import <nixpkgs> {}; pkgs.mkShell {}'

g++ main.cc && echo ok
# ok

echo $NIX_LDFLAGS
# -rpath /nix/store/rwzyc7anbdhw4cjh45r4m172xirncp8h-nix-shell/lib64 -rpath /nix/store/rwzyc7anbdhw4cjh45r4m172xirncp8h-nix-shell/lib
```
edit: added `NIX_LDFLAGS`

useless trace. gcc is simply using NIX_LDFLAGS
**nix develop**

> strace -v -s 999 g++ main.cpp
>
> execve("/nix/store/j5vhrywqmz1ixwhsmmjjxa85fpwryzh0-gcc-11.3.0/bin/g++", [ ... "-Wl,-rpath", "-Wl,/tmp/yes", "-Wl,space/outputs/out/lib64", "-Wl,-rpath", "-Wl,/tmp/yes", "-Wl,space/outputs/out/lib", ... "NIX_LDFLAGS_x86_64_unknown_linux_gnu=-rpath /tmp/yes space/outputs/out/lib64 -rpath /tmp/yes space/outputs/out/lib ...
>
> wait4(1937064, /nix/store/cz52w8xf3i1d3xvzpzd9abf7rvpl9017-binutils-2.38/bin/ld: cannot find space/outputs/out/lib64: No such file or directory
> /nix/store/cz52w8xf3i1d3xvzpzd9abf7rvpl9017-binutils-2.38/bin/ld: cannot find space/outputs/out/lib: No such file or directory

note:
`"-Wl,-rpath", "-Wl,/tmp/yes", "-Wl,space/outputs/out/lib"`
should be
`"-Wl,-rpath", "-Wl,/tmp/yes space/outputs/out/lib"`

**nix-shell**

> strace -v -s 999 g++ main.cpp
>
> execve("/nix/store/42izybv2fz3ps5pcg3dvcmn85pc9406y-gcc-11.3.0/bin/g++", [ ... "-Wl,-rpath", "-Wl,/nix/store/rwzyc7anbdhw4cjh45r4m172xirncp8h-nix-shell/lib64", "-Wl,-rpath", "-Wl,/nix/store/rwzyc7anbdhw4cjh45r4m172xirncp8h-nix-shell/lib",

both paths dont exist, but this is ok

**what is -Wl?**

`"-Wl,-rpath", "-Wl,/nix/store/rwzyc7anbdhw4cjh45r4m172xirncp8h-nix-shell/lib"`
causes gcc to pass these 2 args to the linker:
`-rpath /nix/store/rwzyc7anbdhw4cjh45r4m172xirncp8h-nix-shell/lib`

see also https://stackoverflow.com/questions/6562403/i-dont-understand-wl-rpath-wl
