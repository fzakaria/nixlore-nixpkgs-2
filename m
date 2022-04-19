From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umoria: init at 5.7.15
Date: Tue, 19 Apr 2022 21:24:29 +0000
Message-ID: <169120.rc853499323@nixpkgs.nixlore.dev>
In-Reply-To: <169120.rc852483323@nixpkgs.nixlore.dev>
References: <169120@nixpkgs.nixlore.dev> <169120.rc852483323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169120#discussion_r853499323
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/umoria/default.nix b/pkgs/games/umoria/default.nix
> @@ -0,0 +1,60 @@
> +{ lib, gcc9Stdenv, fetchFromGitHub, autoreconfHook, cmake, ncurses6 }:
> +let
> +  savesDir = "~/.umoria/";
> +in
> +gcc9Stdenv.mkDerivation rec {

In the [official README](https://github.com/dungeons-of-moria/umoria#readme) it's written that it is "tested against GCC 8.x, and 9.3, with ncurses 6.x, although recent earlier versions should also work fine".
I tried compiling it using the current unstable's `stdenv` (GCC 10.0.3) and the compilation failed.
I think it could be easily patched to make it compile with GCC 10, but after reading the README I would keep using `gcc9Stdenv`.
