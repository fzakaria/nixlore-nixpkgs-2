From: "ShrykeWindgrace" <ShrykeWindgrace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can not wrap "luajithbtex" in a TeX project that does not use luatex
Date: Sun, 27 Dec 2020 13:51:25 +0000
Message-ID: <107721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107721
X-GitHub-Login: ShrykeWindgrace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I am trying to build a simple TeX-based project with `nix-build` and the following `default.nix`:
```nix
with import <nixpkgs> {};

stdenv.mkDerivation rec {
    name = "name-of-the-project";
    buildInputs = [
        gnumake
        (texlive.combine { inherit (texlive) scheme-basic latexmk cm-super; })
    ];
    src = pkgs.lib.sources.sourceFilesBySuffices ./. [".tex" "Makefile" ".png"];
}
```
The relevant part of `Makefile` is merely `latexmk -pdf Main.tex`.

Running `nix-build` gives
```
Builder called die: Cannot wrap '/nix/store/x331fafnf79rj4b1pz1qaps4rgfys5al-texlive-bin-2020/bin/luajithbtex' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/wjf7b7gryjbxjax2ak2d7mqhk8g1m7zl-hook/nix-support/setup-hook
36 makeWrapper /nix/store/wjf7b7gryjbxjax2ak2d7mqhk8g1m7zl-hook/nix-support/setup-hook
1361 wrapBin /nix/store/wcmmm3azzxpvlh58ma2w2n8p19298drm-stdenv-linux/setup
1400 genericBuild /nix/store/wcmmm3azzxpvlh58ma2w2n8p19298drm-stdenv-linux/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh
```
The directory `/nix/store/x331fafnf79rj4b1pz1qaps4rgfys5al-texlive-bin-2020/bin/` does not contain `luajithbtex` executable (no lua* files at all). I do not use` luatex`.

**To Reproduce**
Steps to reproduce the behavior:
1. win10+WSL+ubuntu18+"nix-as-package-manager"
2. run nix-build against aforementioned default.nix

I do not have access to another setup to test this build in other conditions.

**Expected behavior**
The project builds - or at least tries to run latexmk

**Additional context**
I am running this on  a win10+WSL+ubuntu18+"nix-as-package-manager", following nixpkgs-unstable, updated this morning.

**Notify maintainers**

@veprbl , I guess =)

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-18362-Microsoft, Ubuntu, 18.04.4 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(tzy1wsl): `"home-manager, nixpkgs-21.03pre259843.c4c899d3ef1"`
 - nixpkgs: `/home/username/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107721
