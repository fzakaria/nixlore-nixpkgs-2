From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gemstash: init module
Date: Sat, 13 Aug 2022 14:30:14 +0000
Message-ID: <186076.rc945154597@nixpkgs.nixlore.dev>
In-Reply-To: <186076.patch.70073985ae85@nixpkgs.nixlore.dev>
References: <186076@nixpkgs.nixlore.dev> <186076.patch.70073985ae85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186076#discussion_r945154597
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/development/gemstash.nix b/nixos/modules/services/development/gemstash.nix
> @@ -0,0 +1,158 @@
> [...]
> +      description = "Extra options for the config file";
> +    };
> +  };
> +
> +  config =
> +    let
> +      cfg = config.services.gemstash;
> +      gemstash_settings_names = {

This adds a large amount of complexity to the module and results in a bad user experience: abstraction for no value.

Please take a look through [RFC 42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) and consider replacing your configuration file options with a single `settings` option.

Don't hesitate if you have any questions and keep in mind there are many NixOS modules which implement this pattern that you can look at for inspiration.
