From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Tue, 25 Aug 2020 00:47:41 +0000
Message-ID: <92621.rc476012086@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc472570241@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc472570241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r476012086
X-GitHub-Login: aanderse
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

@aciceri if you rebase your fork then you will have the most up to date version and can continue :+1:
