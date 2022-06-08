From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex-coop: init at 0.pre+date=2022-05-14
Date: Wed, 08 Jun 2022 10:40:14 +0000
Message-ID: <174759.rc892201718@nixpkgs.nixlore.dev>
In-Reply-To: <174759.rc886873527@nixpkgs.nixlore.dev>
References: <174759@nixpkgs.nixlore.dev> <174759.rc886873527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174759#discussion_r892201718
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

Actually, just saw that the way it currently is already looks kinda what I said (sorry, I forgot how this PR was before saying the previous message).

I still think maybe `default.nix` doesn't need to return an attrset and we can have `sm64ex/default.nix` pointing to the main repo and `sm64ex/coop.nix` being the coop fork, while both import the `sm64ex/generic.nix` to create their derivations. But I will approve as-is.
