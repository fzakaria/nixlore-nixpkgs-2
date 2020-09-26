From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonotic: init
Date: Sat, 26 Sep 2020 12:59:43 +0000
Message-ID: <98739.rc495454541@nixpkgs.nixlore.dev>
In-Reply-To: <98739.rc495451765@nixpkgs.nixlore.dev>
References: <98739@nixpkgs.nixlore.dev> <98739.rc495451765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98739#discussion_r495454541
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/xonotic.nix b/nixos/modules/services/games/xonotic.nix
> @@ -0,0 +1,130 @@
> [...]
> +      home = cfg.dataDir;
> +      createHome = true;
> +      isSystemUser = true;
> +    };
> +
> +    networking.firewall.allowedUDPPorts = let
> +      firewallServers = lib.filterAttrs (name: host: host.openFirewall) cfg.servers;
> +    in lib.mapAttrsToList (name: host: host.config.port) cfg.servers;

extra config is there, because there are cases in a xonotic config, which you cannot make as a key-value pair. But I hope everyone tries to not use it.
