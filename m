From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: added navidrome module
Date: Sat, 12 Sep 2020 22:44:00 +0000
Message-ID: <92621.rc487456025@nixpkgs.nixlore.dev>
In-Reply-To: <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
References: <92621@nixpkgs.nixlore.dev> <92621.patch.fa452a0e58ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92621#discussion_r487456025
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/navidrome.nix b/nixos/modules/services/misc/navidrome.nix
> @@ -0,0 +1,101 @@
> [...]
> +    environment.etc."navidrome/settings.json".text = builtins.toJSON cfg.settings;
> +
> +    services.navidrome.settings = {
> +      DataFolder = dataFolder;
> +      ConfigFile = configFile;
> +    };
> +
> +    systemd.services.navidrome = {

We could potentially use the upstream systemd unit (https://github.com/deluan/navidrome/blob/master/contrib/navidrome.service) and override options as necessary by packaging it appropriately (moving to `/lib/systemd/system` directory) in the navidrome derivation.
