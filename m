From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex-coop: init at 0.pre+date=2022-05-14
Date: Wed, 01 Jun 2022 14:25:31 +0000
Message-ID: <174759.rc886873527@nixpkgs.nixlore.dev>
In-Reply-To: <174759.patch.c035336c8d6f@nixpkgs.nixlore.dev>
References: <174759@nixpkgs.nixlore.dev> <174759.patch.c035336c8d6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174759#discussion_r886873527
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/default.nix b/pkgs/games/sm64ex/default.nix
> @@ -1,71 +1,55 @@
> [...]
> +
> +    meta = {
> +      homepage = "https://github.com/djoslin0/sm64ex-coop";
> +      description = "Super Mario 64 online co-op mod, forked from sm64ex";
> +    };
>    };
> -}
> +}.${branch}

Can we avoid this `.${branch}` here? I think it is better to do something like `callPackage (builtins.getAttrs "sm64ex" (import ../games/sm64ex)) { }` in `all-packages.nix` instead.
