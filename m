From: "jsimonetti" <jsimonetti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] routedns: init at 0.1.5
Date: Mon, 13 Jun 2022 08:43:11 +0000
Message-ID: <174446.rc895470982@nixpkgs.nixlore.dev>
In-Reply-To: <174446.rc895176702@nixpkgs.nixlore.dev>
References: <174446@nixpkgs.nixlore.dev> <174446.rc895176702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174446#discussion_r895470982
X-GitHub-Login: jsimonetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/routedns.nix b/nixos/modules/services/networking/routedns.nix
> @@ -0,0 +1,85 @@
> [...]
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    # Prefer the config file over settings if both are set.
> +    services.routedns.configFile = mkDefault (settingsFormat.generate "routedns.toml" cfg.settings);
> +
> +    systemd.services.routedns = {

Good idea. I will certainly take that up.
