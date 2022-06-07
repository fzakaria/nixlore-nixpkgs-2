From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex-coop: init at 0.pre+date=2022-05-14
Date: Tue, 07 Jun 2022 13:47:05 +0000
Message-ID: <174759.rc891252855@nixpkgs.nixlore.dev>
In-Reply-To: <174759.rc886873527@nixpkgs.nixlore.dev>
References: <174759@nixpkgs.nixlore.dev> <174759.rc886873527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174759#discussion_r891252855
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

You could create a `sm64ex/common.nix` where you would export a function that contains everything shared between both of them, and them import this function in both `sm64ex/default.nix` and `sm64ex/coop.nix`.

I think this would arguably make it more easier to add future forks, instead of adding more and more in an increasingly large `sm64ex/default.nix` file.
