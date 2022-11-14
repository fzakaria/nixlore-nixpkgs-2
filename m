From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Mon, 14 Nov 2022 22:45:33 +0000
Message-ID: <199363.rc1022139517@nixpkgs.nixlore.dev>
In-Reply-To: <199363.rc1021685602@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.rc1021685602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1022139517
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/documentation.nix b/nixos/modules/misc/documentation.nix
> @@ -294,16 +294,36 @@ in
> [...]
> +          options = {
> +            prefix = mkOption {
> +              type = types.path;
> +              description = lib.mdDoc "The prefix under which modules from this source are found.";
> +            };
> +            name = mkOption {
> +              type = with types; nullOr (strMatching "[a-zA-Z0-9._+-]+");
> +              default = null;

@roberth Imagine a NixOS module source under version control, checked out in a home directory. If there's a module at the top level, e.g. `$CHECKOUT/configuration.nix`, the base name of `$CHECKOUT` isn't necessarily stable between checkouts. We should avoid looking at parents of the top-level. If we don't provide a default module source name, this path renders in documentation as `<configuration.nix>`. If the source then imports a module from `$CHECKOUT/nixpkgs/nixos/system/build.nix`, its path then renders as `<nixpkgs/nixos/system/build.nix>`, which is the path of an existing Nixpkgs module. (This example is contrived, but the situation can reasonably occur if multiple external module sets use simple paths.) On the other hand, if we provide a default module source name of `_unknown/`, then the former path renders as `<_unknown/configuration.nix>` and the latter path renders as `<_unknown/nixpkgs/nixos/system/build.nix>`.

This approach can still result in collisions, but a default name of `_unknown` sticks out and looks ugly enough that anyone who notices will change it, and the leading underscore is conventional for internal Nix & Nixpkgs names.

If we wanted the name to stick out more and be easier to search, `_unknown-module-source` could work really well (`<_unknown-module-source/configuration.nix>`).

On the `…/configuration.nix` note from earlier, we may want to add `config.nixos.extraModuleSources = [ { name = "nixos-config"; prefix = ./.; } ];` to the `/etc/nixos/configuration.nix` template.
