From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add find and findSuffix to lib.filesystem
Date: Wed, 31 Aug 2022 09:18:04 +0000
Message-ID: <188354.rc959358432@nixpkgs.nixlore.dev>
In-Reply-To: <188354.rc958843682@nixpkgs.nixlore.dev>
References: <188354@nixpkgs.nixlore.dev> <188354.rc958843682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188354#discussion_r959358432
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -54,4 +54,48 @@
> [...]
> +  #       Nixpkgs disallows import from derivation. If the path parameter is a local directory,
> +  #       this note does not apply.
> +  #
> +  # Example:
> +  #   findSuffix ".h" ./src
> +  #
> +  # Returns:
> +  #  [ "/nix/store/p5vg4rdba95snvxd7p0km695jnm8vvwh/foo.h" ]

> Needs to be updated, it shouldn't be a Nix store path

Why not? Path hashing is stable. It must be for reproducibility, and this is tested for in the nix codebase.
If it fails, nix has gone insane and I would like to know :)
