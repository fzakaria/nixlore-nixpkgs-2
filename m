From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex-coop: init at 0.pre+date=2022-05-14
Date: Thu, 02 Jun 2022 20:25:17 +0000
Message-ID: <174759.rc888384347@nixpkgs.nixlore.dev>
In-Reply-To: <174759.rc886873527@nixpkgs.nixlore.dev>
References: <174759@nixpkgs.nixlore.dev> <174759.rc886873527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174759#discussion_r888384347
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

I think that would be a bit annoying to maintain, seeing how there are many more forks of sm64ex which I intend to package in the future. Almost none of these have the building phase altered, so I think it'd be nice to inherit from a generic derivation like we do now so that we only need to swap out `src` and `name`.
