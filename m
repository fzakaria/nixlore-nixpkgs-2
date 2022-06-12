From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routedns: init at 0.1.5
Date: Sun, 12 Jun 2022 13:34:38 +0000
Message-ID: <174446.rc895175664@nixpkgs.nixlore.dev>
In-Reply-To: <174446.patch.829167bd27d6@nixpkgs.nixlore.dev>
References: <174446@nixpkgs.nixlore.dev> <174446.patch.829167bd27d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174446#discussion_r895175664
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routedns.nix b/nixos/modules/services/networking/routedns.nix
> @@ -0,0 +1,85 @@
> [...]
> +      type = types.package;
> +      description = "RouteDNS package to use.";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    # Prefer the config file over settings if both are set.
> +    services.routedns.configFile = mkDefault (settingsFormat.generate "routedns.toml" cfg.settings);

Put this in `configFile.default` instead. Simpler because the module system takes care of it for you, no need for `mkDefault`.
