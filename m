From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Platform config improvements
Date: Sat, 28 Nov 2020 23:18:17 +0000
Message-ID: <105294.rc532117965@nixpkgs.nixlore.dev>
In-Reply-To: <105294.patch.9918ba2dbaf2@nixpkgs.nixlore.dev>
References: <105294@nixpkgs.nixlore.dev> <105294.patch.9918ba2dbaf2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105294#discussion_r532117965
X-GitHub-Login: matthewbauer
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

I wonder if anything is using this? Might want to do a quick grep of nixpkgs and other places to make sure we aren't accidentally introducing new warnings. I'd actually prefer if these are internal interfaces that can't be reached outside of nixpkgs (via let bindings or whatever).
