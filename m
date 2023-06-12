From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Mon, 12 Jun 2023 22:09:51 +0000
Message-ID: <236295.rc1227291573@nixpkgs.nixlore.dev>
In-Reply-To: <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev> <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#discussion_r1227291573
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -16,6 +16,20 @@ in
> [...]
> +      defaultText = literalExpression "pkgs.lemmy-server";
> +    };
> +
> +    packages.lemmy-ui = mkOption {
> +      type = types.package;
> +      description = lib.mdDoc "lemmy-ui package to use.";
> +      default = pkgs.lemmy-ui;
> +      defaultText = literalExpression "pkgs.lemmy-ui";

Use mkPackageOptionMD for both packages
