From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkShell should output a file with all buildInputs listed.
Date: Tue, 11 Aug 2020 17:00:37 +0000
Message-ID: <95191.c672092948@nixpkgs.nixlore.dev>
In-Reply-To: <95191@nixpkgs.nixlore.dev>
References: <95191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95191#issuecomment-672092948
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly; all `buildInputs` for a `mkShell` are runtimeDeps :)

Another algorithmic solution:
1. get all immediate build inputs for the `shell.nix`
2. now _recursively traverse_ only the **runtime closure** of those immediate build inputs.

I think you can do this with `--references`

## Demo

**shell.nix**
```nix
let nixpkgs = import <nixpkgs> {};
in
with nixpkgs;
with stdenv;
with stdenv.lib;
mkShell {
  name = "example-shell";
  buildInputs = [chromium];
}
```
1. get the immediate dependencies.
```bash
nix-store --query --references $(nix-instantiate shell.nix)
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
/nix/store/72kcdqdnz8myr2s28phzi48cv2a8q5x3-bash-4.4-p23.drv
/nix/store/04jbnjp8522lv7bpwzp2jy8nihplj9kk-chromium-84.0.4147.105.drv
/nix/store/prnb5ax5x8xapg5xmmh8w1c7zx8f0j9c-stdenv-linux.drv
```
2. turn each one into their _realization_
```bash
nix-store --query --references $(nix-instantiate shell.nix) | xargs nix-store --realise 

/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
/nix/store/06akidwy6abqmyg7zxjypfmicb6w8kg2-bash-4.4-p23-dev
/nix/store/6x8k8ii5r17ja2pz330m1mds3a59rgar-bash-4.4-p23-info
/nix/store/j8vysakw78bpgngba32hfwwikqda9yx2-bash-4.4-p23
/nix/store/k5b99lhnldpakyxq7w6h856f0bd9xmgp-bash-4.4-p23-doc
/nix/store/ns9m0fxkrnxya6vdf4j1phbrgczzkqrl-bash-4.4-p23-man
/nix/store/ibfby99rib29x8913ifj3s4hd4rgngdp-chromium-84.0.4147.105
/nix/store/wbcgg7phnp0iplgvmdfw4px3zki5d85b-chromium-84.0.4147.105-sandbox
/nix/store/ldrs1bpjqnnya94mpwsyj94wrk54hg1m-stdenv-linux
```
3. collect the runtime closure for each store path now
```
nix-store --query --references $(nix-instantiate shell.nix) | xargs nix-store --realise | xargs nix-store --query --requisites | head
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/dp7i2xjbmmgn5r69jh7iiw57z54nnn6h-libunistring-0.9.10
/nix/store/fwrhy0xaxzm2fp3fh29939n529vi7dxz-libidn2-2.3.0
/nix/store/aqq6367snc1zh3fs1pc4j4zm5h80vkkz-glibc-2.31
/nix/store/41ps3rrqcs5xfpm3ckpvjrjbnrzi0w8x-zlib-1.2.11
/nix/store/7m82h4nw3yrpjghlxn48ihiqvlb3nx2k-libpng-apng-1.6.37
/nix/store/gj7nfaddnd54nnfjdyff8c98rl65nb1h-bzip2-1.0.6.0.1
/nix/store/0244z1bijiwhf4i3vgkga6kwdxphf2ys-freetype-2.10.2
/nix/store/j8vysakw78bpgngba32hfwwikqda9yx2-bash-4.4-p23
/nix/store/06akidwy6abqmyg7zxjypfmicb6w8kg2-bash-4.4-p23-dev
/nix/store/0bs9zslhjqmbqzd4qgz67c1f2q6vymkl-perl5.30.3-IO-HTML-1.001
```
```
nix-store --query --references $(nix-instantiate shell.nix) | xargs nix-store --realise | xargs nix-store --query --requisites | wc -l

221
```
:fireworks:  yay! 221 is a way smaller set than **2093**

@domenkozar that's a pretty large shell line; but maybe your **cachix** documentation should update for it?

It would be great to handle that though through _nix_ itself rather than this combinatorics of shell commands :)
:100:
