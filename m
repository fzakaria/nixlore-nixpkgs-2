From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex-coop: init at 0.pre+date=2022-05-14
Date: Wed, 01 Jun 2022 22:50:11 +0000
Message-ID: <174759.rc887360597@nixpkgs.nixlore.dev>
In-Reply-To: <174759.rc886873527@nixpkgs.nixlore.dev>
References: <174759@nixpkgs.nixlore.dev> <174759.rc886873527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174759#discussion_r887360597
X-GitHub-Login: IvarWithoutBones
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

> Can we avoid this .${branch} here? I think it is better to do something like callPackage (builtins.getAttrs "sm64ex" (import ../games/sm64ex)) { } in all-packages.nix instead.

We need packages like `callPackage` and `autoPatchelfHook` in `sm64ex/default.nix`, not sure how to do that without it being a function called with `callPackage`. `builtins.getAttr` only seems to want to work if our import is an attrset instead of a function. Unless we inherit it in `all-packages.nix` but that doesn't sound very nice.

> Another option that may work too: callPackage (inherit (import ../games/sm64ex) sm64ex) { }.

Tried this as well, but hit a syntax error explaining `inherit` is unexpected here.
