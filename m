From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heisenbridge: 1.7.0 -> 1.7.1
Date: Thu, 25 Nov 2021 11:45:23 +0000
Message-ID: <147024.rc756817814@nixpkgs.nixlore.dev>
In-Reply-To: <147024.patch.f8fddafe3c8a@nixpkgs.nixlore.dev>
References: <147024@nixpkgs.nixlore.dev> <147024.patch.f8fddafe3c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147024#discussion_r756817814
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/heisenbridge/default.nix b/pkgs/servers/heisenbridge/default.nix
> @@ -1,16 +1,24 @@
> [...]
>    };
>  
> +  patches = [
> +    # Compatibility with aiohttp 3.8.0
> +    (fetchpatch {
> +      url = "https://github.com/hifi/heisenbridge/commit/cff5d33e0b617e6cf3a44dc00c72b98743175c9e.patch";
> +      sha256 = "sha256-y5X4mWvX1bq0XNZNTYUc0iK3SzvaHpS7px53I7xC9c8=";
> +    })

For pythonPackages this is normally done via substituteInPlace to create less merge conflicts.
