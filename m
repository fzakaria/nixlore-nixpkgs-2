From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/evdevremapkeys: init
Date: Wed, 29 Jul 2020 07:56:00 +0000
Message-ID: <94100.rc462109582@nixpkgs.nixlore.dev>
In-Reply-To: <94100.rc461942101@nixpkgs.nixlore.dev>
References: <94100@nixpkgs.nixlore.dev> <94100.rc461942101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94100#discussion_r462109582
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/evdevremapkeys.nix b/nixos/modules/services/hardware/evdevremapkeys.nix
> @@ -0,0 +1,79 @@
> [...]
> +  cfgFile = pkgs.writeText "config.yaml" (builtins.toJSON fullConfig);
> +in {
> +
> +  options.services.evdevremapkeys = {
> +
> +    # Note: this corresponds to the YAML configuration that evdevremap keys
> +    # expects.
> +    devices = mkOption {

We could add an option `options.services.evdevremapkeys.extraConfig` of type `lines` 

and set  `config.services.evdevremapkeys.extraConfig = mkDefault cfgFile` ?

This is a pattern often used in NixOS to give people an escape hatch if nixos' module system gets out of sync with upstream temporarily...

However I don't really have a strong opinion.  this daemon's config seems small enough that I believe it will remain very stable for the forseeable future
