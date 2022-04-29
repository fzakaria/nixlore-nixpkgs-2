From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] keyd: init at 2.2.5-beta and Keyd module
Date: Fri, 29 Apr 2022 12:34:38 +0000
Message-ID: <158793.rc861759229@nixpkgs.nixlore.dev>
In-Reply-To: <158793.r957657542@nixpkgs.nixlore.dev>
References: <158793@nixpkgs.nixlore.dev> <158793.r957657542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158793#discussion_r861759229
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/keyd.nix b/nixos/modules/services/hardware/keyd.nix
> @@ -0,0 +1,68 @@
> [...]
> +          KeyD Package to use
> +        '';
> +      };
> +
> +      configuration = mkOption {
> +        type = types.attrsOf (types.submodule ({ config, options, ... }: {
> +          options = {
> +            text = mkOption {

Do you gain anything by making this a submodule instead of just making it a `listOf`? The name of the config file is largely irrelevant, isn't it? Also I'd prefer making this a `lisfOf path`, to have the config in a separate file, but that's just personal preference.
