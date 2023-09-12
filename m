From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level: use lib.systems.equals for crossSystem
Date: Tue, 12 Sep 2023 19:44:43 +0000
Message-ID: <254763.rc1323483558@nixpkgs.nixlore.dev>
In-Reply-To: <254763.patch.d4063e0330ec@nixpkgs.nixlore.dev>
References: <254763@nixpkgs.nixlore.dev> <254763.patch.d4063e0330ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254763#discussion_r1323483558
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/default.nix b/pkgs/top-level/default.nix
> @@ -61,10 +61,23 @@ in let
> [...]
> +  #
> +  # Note that it is generally not possible to compare systems as given in
> +  # parameters. E.g. system is initialized to
> +  #
> +  #   localSystem.system = "x86_64-linux";
> +  #   crossSystem.config = "x86_64-unknown-linux-gnu";
> +  #
> +  # when using `legacyPackages.x86_64-linux.pkgsCross.gnu64` from flakes.

I don't think it is good to mention flakes here. We should be talking about what sort of arguments this thing receives in isolation, not who is calling it (flakes or otherwise).
