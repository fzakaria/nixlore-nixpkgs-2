From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Platform config improvements
Date: Sat, 28 Nov 2020 23:31:35 +0000
Message-ID: <105294.rc532118995@nixpkgs.nixlore.dev>
In-Reply-To: <105294.rc532117965@nixpkgs.nixlore.dev>
References: <105294@nixpkgs.nixlore.dev> <105294.rc532117965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105294#discussion_r532118995
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -469,17 +468,27 @@ rec {
> [...]
> -      armv7l-linux = armv7l-hf-multiplatform;
> -      aarch64-linux = aarch64-multiplatform;
> -      mipsel-linux = fuloong2f_n32;
> -      powerpc64le-linux = powernv;
> -    }.${system} or pcBase;
> +  # Deprecated 2020-11
> +  selectBySystem = system:
> +    lib.warn "`selectBySystem` is deprecated use `lib.systems.platforms.select`"

That's fine with me. I doubt it's used either.
