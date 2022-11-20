From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Postgrest Service
Date: Sun, 20 Nov 2022 06:12:54 +0000
Message-ID: <191201.rc1027231833@nixpkgs.nixlore.dev>
In-Reply-To: <191201@nixpkgs.nixlore.dev>
References: <191201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191201#discussion_r1027231833
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -221,7 +221,21 @@ self: super: {
> [...]
> +  }) (doJailbreak (dontCheck (super.postgrest.overrideAttrs (old: { src =
> +    pkgs.fetchFromGitHub {
> +      owner = "postgrest";
> +      repo = "postgrest";
> +      rev = "v10.0.0";
> +      sha256 = "sha256-nqWM5XBD1b4NEM8j5ifKd6VIrjFj09c3cz34Ha8bivk=";
> +    };
> +   })))));

Could you send this as a change to the `haskell-updates` branch?

A couple things:

- We don't use `unmarkBroken`, but instead remove the program from `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml` and regenerate packages with `maintainers/scripts/haskell/regenerate-hackage-packages.sh`.
- We generally don't override the source of Haskell packages (but instead use something like `postgrest_10_0_0` if you want the latest version).
- Using `lib.pipe` would probably let you write this a little cleaner.
- You probably want to define `postgrest` as a top-level package, and call `justStaticExecutables` on it (similar to other Haskell packages on the top-level).  And then reference the top-level package from the NixOS service.
