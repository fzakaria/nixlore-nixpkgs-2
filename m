From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-ld: 1.0.0 -> 1.0.2
Date: Sun, 15 May 2022 19:03:51 +0000
Message-ID: <173034.rc873210744@nixpkgs.nixlore.dev>
In-Reply-To: <173034.rc873156309@nixpkgs.nixlore.dev>
References: <173034@nixpkgs.nixlore.dev> <173034.rc873156309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173034#discussion_r873210744
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nix-ld/default.nix b/pkgs/os-specific/linux/nix-ld/default.nix
> @@ -1,49 +1,61 @@
> [...]
> -    };
> +  libDir =
> +    if
> +      stdenv.system
> +      == "x86_64-linux"
> +      || stdenv.system == "mips64-linux"
> +      || stdenv.system == "powerpc64le-linux"
> +    then "/lib64"

It's not defined by glibc this way for aarch64. My guess is that aarch64 does not really have multi-lib support.
