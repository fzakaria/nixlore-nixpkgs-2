From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Sun, 18 Oct 2020 00:20:42 +0000
Message-ID: <100871.rc506998621@nixpkgs.nixlore.dev>
In-Reply-To: <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev> <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#discussion_r506998621
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,123 @@
> [...]
> +      };
> +      unitConfig.ConditionDirectoryNotEmpty = "!${cfg.dataDir}";
> +    };
> +
> +    systemd.services.ipfs-cluster = {
> +      path = [ "/run/wrappers" pkgs.ipfs-cluster ];
> +      environment.IPFS_PATH = cfg.dataDir;
> +      wantedBy = [ "default.target" ];

Most services will be `wantedBy` `multi-user.target`. I'm not familiar with this daemon so can you please confirm?
