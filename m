From: "EBADBEEF" <EBADBEEF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Sat, 18 Nov 2023 01:03:00 +0000
Message-ID: <238392.c1817301126@nixpkgs.nixlore.dev>
In-Reply-To: <238392@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#issuecomment-1817301126
X-GitHub-Login: EBADBEEF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this program showed up on hacker news today I went looking in nixpkgs! Can you explain why the SDK is needed to build? I wasn't really able to understand it. Is that only for 64 bit or non-x86 builds? I don't have any of the other games to test it with at  the moment. I would suggest splitting it into a 32-bit and 64-bit package (kinda like wine).

I was able to get a 32 bit build running against the latest git:
```
nix-shell -E 'let pkgs=(import <nixpkgs> {}).pkgsi686Linux; in with pkgs; stdenv.mkDerivation { name="xash3d-fwgs"; buildInputs = [ python3 pkg-config wafHook SDL2 libopus freetype fontconfig cmake ]; } '
$ wafConfigurePhase
$ wafBuildPhase
$ ./waf install --destdir="$PWD/destdir"
```
A couple issues I ran into:
- for 32 bit build, I needed to copy (prebuilt?!) vgui.so from 3rdparty/vgui_support/vgui-dev/lib
- libopus needs to be >= 1.4 (not yet in nixos 23.05), but this is not important

I tested your package on nixos 23.05. I had to change `wafInstallFlags` to `installFlags` but it still installed into the wrong place! (out/nix/store/.... instead of out/bin/), so I had to tweak it a bit:
```
# wafConfigureFlags ... "--prefix=/"
installFlags = [ "--destdir=${placeholder "out"}" ];
```
*EDIT: I think you might also want to add `dontAddPrefix` for wafHook to not automatically set the prefix. That way I can get it to install to relative paths better.

The command I used to build in its own folder outside of nixpkgs: `NIXPKGS_ALLOW_UNFREE=1 nix-build -E 'with import <nixpkgs> {}; callPackage ./. {}'`
