From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Wed, 19 Aug 2020 10:36:50 +0000
Message-ID: <92621.rc472931502@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc472570241@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc472570241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r472931502
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,102 @@
> [...]
> +  config = mkIf cfg.enable {
> +
> +    environment.etc."navidrome/settings.json".text = builtins.toJSON (cfg.settings // {
> +      DataFolder = dataFolder;
> +      ConfigFile = configFile;
> +    } // (attrsets.optionalAttrs (attrsets.hasAttrByPath ["Port"] cfg.settings) {
> +      Port = builtins.toString cfg.settings.Port;
> +    }));

I did this, the only problem of this approach is that `navidrome` wants a string as port so I cannot longer pass it as integer.
