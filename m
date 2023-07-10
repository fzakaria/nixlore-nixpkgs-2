From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boswars: init at 2.8
Date: Mon, 10 Jul 2023 10:05:10 +0000
Message-ID: <242488.c1628636162@nixpkgs.nixlore.dev>
In-Reply-To: <242488@nixpkgs.nixlore.dev>
References: <242488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242488#issuecomment-1628636162
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe it's normal but I couldnt start the game on sway:
> 
> ```
> $ echo $SDL_VIDEODRIVER
>  wayland
> $ results/boswars/bin/boswars 
> Can't open file 'preferences.lua': No such file or directory
> Couldn't initialize SDL: No available video device
> ```
@teto 
The main dev doesn't have wayland and hasn't tested that.
The game has been ported to SDL2 on `master` you could try that and see if it fixes the problem.
If you want to try it you have to change the SDL dependency to SDL2:

```nix
{ lib, stdenv, makeWrapper, fetchpatch, fetchFromGitea, python3, zlib, strace
, libGLU, SDL2, pkg-config, lua5_1, libpng, libtheora, libvorbis, makeDesktopItem }:
```
```nix
nativeBuildInputs =
    [ makeWrapper strace python3 pkg-config zlib libGLU SDL2 lua5_1 libpng ];
```
and the revision to the last commit sha

```nix
  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = pname;
    repo = pname;
    rev = "4586e5a8bd120ab1168100e459e6991420c9e24b";
    hash = "sha256-VzwxQ5f388RlEzi1GeiGAw80s//uNCvEOrIh7/YeCys=";
  };
  ```
