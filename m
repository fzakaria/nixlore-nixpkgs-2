From: "jsimonetti" <jsimonetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routedns: init at 0.1.5
Date: Mon, 13 Jun 2022 08:41:21 +0000
Message-ID: <174446.rc895469208@nixpkgs.nixlore.dev>
In-Reply-To: <174446.rc895175664@nixpkgs.nixlore.dev>
References: <174446@nixpkgs.nixlore.dev> <174446.rc895175664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174446#discussion_r895469208
X-GitHub-Login: jsimonetti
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

I'm not familiar with that way. Do you mean this?
`services.routedns.configFile.default =  settingsFormat.generate "routedns.toml" cfg.settings;`

_I just realized the 2nd option I asked was identical :) The above question still stands though._
