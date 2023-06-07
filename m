From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/lemmy: misc improvements
Date: Wed, 07 Jun 2023 02:41:18 +0000
Message-ID: <236295.rc1220735094@nixpkgs.nixlore.dev>
In-Reply-To: <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
References: <236295@nixpkgs.nixlore.dev> <236295.patch.a3527512d7a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236295#discussion_r1220735094
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lemmy.nix b/nixos/modules/services/web-apps/lemmy.nix
> @@ -16,6 +16,20 @@ in
> [...]
> +    packages.lemmy-server = mkOption {
> +      type = types.package;
> +      description = lib.mdDoc "lemmy-server package to use.";
> +      default = pkgs.lemmy-server;
> +      defaultText = literalExpression "pkgs.lemmy-server";
> +    };
> +
> +    packages.lemmy-ui = mkOption {

Should I:

1. put this here as `services.lemmy.packages.lemmy-ui` like gitlab does it
2. do it like `services.lemmy.ui.package` and rename `services.lemmy.packages.lemmy-server` to `services.lemmy.package`

?
