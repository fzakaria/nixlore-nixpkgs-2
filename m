From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] SuperTuxKart: Replaced some bundled libraries with system ones
Date: Sat, 27 Jun 2020 15:53:42 +0000
Message-ID: <91421.rc446539891@nixpkgs.nixlore.dev>
In-Reply-To: <91421.patch.b2b28fcad3d8@nixpkgs.nixlore.dev>
References: <91421@nixpkgs.nixlore.dev> <91421.patch.b2b28fcad3d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91421#discussion_r446539891
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/super-tux-kart/default.nix b/pkgs/games/super-tux-kart/default.nix
> @@ -11,44 +12,73 @@ let
> [...]
>  
> -  enableParallelBuilding = true;
> -
>    cmakeFlags = [
>      "-DBUILD_RECORDER=OFF"         # libopenglrecorder is not in nixpkgs
>      "-DUSE_SYSTEM_ANGELSCRIPT=OFF" # doesn't work with 2.31.2 or 2.32.0
>      "-DCHECK_ASSETS=OFF"
> +    "-DUSE_SYSTEM_ENET=ON"

if we whitelist enet, then we don't use the system one
