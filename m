From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/logrotate: switch `paths` option type from listOf to attrsOf
Date: Fri, 21 Aug 2020 19:32:14 +0000
Message-ID: <95809.rc474895374@nixpkgs.nixlore.dev>
In-Reply-To: <95809.rc474362104@nixpkgs.nixlore.dev>
References: <95809@nixpkgs.nixlore.dev> <95809.rc474362104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95809#discussion_r474895374
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -5,54 +5,95 @@ with lib;
> [...]
> -        description = "How many rotations to keep";
> -      };
> -      extraConfig = mkOption {
> -        type = types.lines;
> -        default = "";
> -        description = "Extra logrotate config options for this path";
> +  pathOpts =
> +    { config, name, ... }:

Assigning `extraConfig` doesn't need a reference. Note that `{ config.extraConfig = "..."; }` is just shorthand for `{ "config" = { "extraConfig" = "..."; }; }`, and the key strings are not influenced at all by any variables in scope.

So, you'll see that even if you remove `{ config, name, ... }:` completely, it will still evaluate just fine
