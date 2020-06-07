From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 07 Jun 2020 20:59:42 +0000
Message-ID: <89572.rc436401290@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc436399968@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc436399968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r436401290
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -6,41 +6,113 @@ let
> [...]
> -  '';
> +  settingsSubmodule = let
> +    validConfigTypes = with types; either int (either str (either bool float));
> +  in {
> +    options = {
> +      server = mkOption {
> +        type = with types; attrsOf (nullOr (either validConfigTypes (listOf validConfigTypes)));
> +        default = {

I prefer `directory = cfg.stateDir` because if someone sets an option they should expect that to be the value, and other logic in the module might depend on that. The user always has the fallback of using `lib.mkForce` like so: `services.unbound.settings.directory = lib.mkForce "/something/else";`. That being said... maybe `pidfile` and `access-control` should use `mkDefault`. I think a judgement call by someone familiar with `unbound` is required.
