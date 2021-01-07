From: "ShrykeWindgrace" <ShrykeWindgrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not wrap "luajithbtex" in a TeX project that does not use luatex
Date: Thu, 07 Jan 2021 09:30:45 +0000
Message-ID: <107721.c755997891@nixpkgs.nixlore.dev>
In-Reply-To: <107721@nixpkgs.nixlore.dev>
References: <107721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107721#issuecomment-755997891
X-GitHub-Login: ShrykeWindgrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl Thank you for investigating this issue! I tried with your approach on my WSL like this:
 ```bash
 $  ls
 default.nix
 $ cat default.nix
with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/c4c899d3ef1ed21ad62481e715abda491a83ad96.tar.gz") {};

texlive.combine { inherit (texlive) scheme-basic latexmk cm-super; }
 ```
 Running `nix-build` results in
 ```
 <...>
Wrapping './bin/luahbtex'
Wrapping './bin/luajithbtex'
Builder called die: Cannot wrap '/nix/store/l3aih4w0p3y4yqrc4wqy0l6cz4av7h1c-texlive-bin-2020/bin/luajithbtex' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/wjf7b7gryjbxjax2ak2d7mqhk8g1m7zl-hook/nix-support/setup-hook
36 makeWrapper /nix/store/wjf7b7gryjbxjax2ak2d7mqhk8g1m7zl-hook/nix-support/setup-hook
1361 wrapBin /nix/store/wcmmm3azzxpvlh58ma2w2n8p19298drm-stdenv-linux/setup
1400 genericBuild /nix/store/wcmmm3azzxpvlh58ma2w2n8p19298drm-stdenv-linux/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

builder for '/nix/store/ni2rcjjsq0bkjic9c4g7kp7b5a98wmyp-texlive-combined-2020.drv' failed with exit code 1
error: build of '/nix/store/ni2rcjjsq0bkjic9c4g7kp7b5a98wmyp-texlive-combined-2020.drv' failed

 ```
 Full logs: https://pastebin.com/sxdAmwiR

 Addendum: on a ubuntu18+nix the `nix-build` runs ok with final output line
` /nix/store/1mzp3mqj3lzaac0jv0m1d7fhx2vd87ss-texlive-combined-2020`
