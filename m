From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-libgpiod: add python3 to nativeBuildInputs; add to PYTHONPATH; resolves #166049
Date: Wed, 20 Apr 2022 17:27:39 +0000
Message-ID: <167867.rc854385103@nixpkgs.nixlore.dev>
In-Reply-To: <167867.patch.6b8ee0b825f8@nixpkgs.nixlore.dev>
References: <167867@nixpkgs.nixlore.dev> <167867.patch.6b8ee0b825f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167867#discussion_r854385103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpiod/default.nix b/pkgs/development/libraries/libgpiod/default.nix
> @@ -3,7 +3,7 @@
>  , enablePython ? false, python3, ncurses }:
>  
>  stdenv.mkDerivation rec {
> -  pname = "libgpiod";
> +  pname = lib.optionals enablePython "${python3.libPrefix}-" + "libgpiod";

I'd rather move this to pythonPackages if possible then we don't need this.
