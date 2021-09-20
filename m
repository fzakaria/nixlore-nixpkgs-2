From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/games: switch to fetchFromGitHub
Date: Mon, 20 Sep 2021 14:55:20 +0000
Message-ID: <138531.rc712247142@nixpkgs.nixlore.dev>
In-Reply-To: <138531.rc712240712@nixpkgs.nixlore.dev>
References: <138531@nixpkgs.nixlore.dev> <138531.rc712240712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138531#discussion_r712247142
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/uqm/3dovideo.nix b/pkgs/games/uqm/3dovideo.nix
> @@ -13,13 +13,15 @@ let
>      slides.intro = 3DOVID:addons/3dovideo/intro/intro.duk
>    '' + lib.concatMapStrings makeSpin (lib.range 0 24));
>  
> -  helper = with haskellPackages; mkDerivation {
> +  helper = with haskellPackages; mkDerivation rec {
>      pname = "uqm3donix";

it is an optional dependency of uqm

https://github.com/NixOS/nixpkgs/commit/1aa68dd29f25b8a00e3edb70bb69a16facf2b653#diff-b737c004068cabdc5982c2507b2859559f0cca4d37cdfa686c400e716de4e393R53

i think i have to build it like this

```
[nix-shell:~/.cache/nixpkgs-review/pr-138531-1/nixpkgs]$ nix-build . --option use3DOVideos true -A uqm
querying info about '/nix/store/9fa6vgwljpay5ln08ddcp1ah4fqgi43y-uqm-0.7.0' on 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/9fa6vgwljpay5ln08ddcp1ah4fqgi43y.narinfo'...
querying info about '/nix/store/16l4y9kf29ccw9wiaqkrabnbbnrm2q6q-uqm-0.7.0-voice.uqm' on 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/16l4y9kf29ccw9wiaqkrabnbbnrm2q6q.narinfo'...
querying info about '/nix/store/174dfksjlafjp643wag8g6xq03gffhbc-uqm-0.7.0-3domusic.uqm' on 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/174dfksjlafjp643wag8g6xq03gffhbc.narinfo'...
querying info about '/nix/store/y942wpcl86bxkrzxgx4as2nipnmr136j-uqm-0.7.0-content.uqm' on 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/y942wpcl86bxkrzxgx4as2nipnmr136j.narinfo'...
these 4 paths will be fetched (129.37 MiB download, 140.72 MiB unpacked):
  /nix/store/16l4y9kf29ccw9wiaqkrabnbbnrm2q6q-uqm-0.7.0-voice.uqm
  /nix/store/174dfksjlafjp643wag8g6xq03gffhbc-uqm-0.7.0-3domusic.uqm
  /nix/store/9fa6vgwljpay5ln08ddcp1ah4fqgi43y-uqm-0.7.0
  /nix/store/y942wpcl86bxkrzxgx4as2nipnmr136j-uqm-0.7.0-content.uqm
copying path '/nix/store/174dfksjlafjp643wag8g6xq03gffhbc-uqm-0.7.0-3domusic.uqm' from 'https://cache.nixos.org'...
copying path '/nix/store/16l4y9kf29ccw9wiaqkrabnbbnrm2q6q-uqm-0.7.0-voice.uqm' from 'https://cache.nixos.org'...
copying path '/nix/store/y942wpcl86bxkrzxgx4as2nipnmr136j-uqm-0.7.0-content.uqm' from 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/nar/1nv3amang61p6r04yprl8cgqg8ig4aipaz2q3rjbjdxd2d05p8lm.nar.xz'...
downloading 'https://cache.nixos.org/nar/098l80s02ihsv7rqph2gayx2a582r51ymnb20lhwydk41xhkjkhl.nar.xz'...
downloading 'https://cache.nixos.org/nar/1w78h659xv4m73wdclhp6hxrlp2p8fg2kjycsacpfgll47hxki8h.nar.xz'...
copying path '/nix/store/9fa6vgwljpay5ln08ddcp1ah4fqgi43y-uqm-0.7.0' from 'https://cache.nixos.org'...
downloading 'https://cache.nixos.org/nar/1fbcs3qx1igcxidql220hjpj10ldrg0vhz2q7nm4f1wvljlbw0jf.nar.xz'...
/nix/store/9fa6vgwljpay5ln08ddcp1ah4fqgi43y-uqm-0.7.0
```

but i don't have the videos

```
[nix-shell:~/.cache/nixpkgs-review/pr-138531-1/nixpkgs]$ ll result/share/uqm/content/addons/
total 8
lrwxrwxrwx 1 root root 66 Jan  1  1970 uqm-0.7.0-3domusic.uqm -> /nix/store/174dfksjlafjp643wag8g6xq03gffhbc-uqm-0.7.0-3domusic.uqm
lrwxrwxrwx 1 root root 63 Jan  1  1970 uqm-0.7.0-voice.uqm -> /nix/store/16l4y9kf29ccw9wiaqkrabnbbnrm2q6q-uqm-0.7.0-voice.uqm
```

i think they should land there

```
  '' + stdenv.lib.optionalString use3DOVideos ''
    ln -s "${videos}" "uqm-${version}/content/addons/3dovideo"
  '';
```

this is too complicated for me to use

@aszlig how to test if `uqm3donix` builds without having the CD?

this does not work

```
[nix-shell:~/.cache/nixpkgs-review/pr-138531-1]$ nix-build nixpkgs/pkgs/games/uqm/3dovideo.nix -A uqm3donix
error: cannot evaluate a function that has an argument without a value ('stdenv')

       Nix attempted to evaluate a function as a top level expression; in
       this case it must have its arguments supplied either by default
       values, or passed explicitly with '--arg' or '--argstr'. See
       https://nixos.org/manual/nix/stable/#ss-functions.

       at /home/davidak/.cache/nixpkgs-review/pr-138531-1/nixpkgs/pkgs/games/uqm/3dovideo.nix:1:3:

            1| { stdenv, lib, requireFile, writeText, fetchFromGitHub, haskellPackages }:
             |   ^
            2|
```
