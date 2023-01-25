From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunarml: init at unstable-2023-06-25
Date: Wed, 25 Jan 2023 17:12:18 +0000
Message-ID: <205407.rc1086923798@nixpkgs.nixlore.dev>
In-Reply-To: <205407.patch.26e7964ad124@nixpkgs.nixlore.dev>
References: <205407@nixpkgs.nixlore.dev> <205407.patch.26e7964ad124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205407#discussion_r1086923798
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/lunarml/default.nix b/pkgs/development/compilers/lunarml/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeBuildInputs = [
> +    mlton
> +  ];
> +
> +  nativeCheckInputs = [
> +    lua5_3
> +    luajit
> +    nodejs

AFAICT we're not actually using luajit or nodejs, because we're only building the `test` target; see https://github.com/minoki/LunarML#building. Those additional targets should be added via `checkTarget` or `checkFlags`, if we want to test them (but I think `test` is probably enough).
