From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Thu, 20 Aug 2020 12:18:43 +0000
Message-ID: <92621.rc473926568@nixpkgs.nixlore.dev>
In-Reply-To: <92621.rc472570241@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.rc472570241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r473926568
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

You're right, the fact is that I created this PR forking `nixpkgs` with a previous version (but now it's updated to 0.29), so I would say to keep the modifications @aanderse suggested trusting that when the PR will be merged it's going to work both with the port as a string and as an integer.
If someone has a better approach please tell me, the only alternative that came to my mind is to create a new pull request with a new fork.
