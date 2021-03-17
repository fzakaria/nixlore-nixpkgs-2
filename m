From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Wed, 17 Mar 2021 21:24:15 +0000
Message-ID: <100871.rc596393068@nixpkgs.nixlore.dev>
In-Reply-To: <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev> <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#discussion_r596393068
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,115 @@
> [...]
> +      serviceConfig = {
> +        ExecStart =
> +          [ "" "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service daemon" ];
> +        User = cfg.user;
> +        Group = cfg.group;
> +      };
> +    };
> +    networking.firewall.allowedTCPPorts = [ 9096 ];

I don't think just opening a firewall port here is a good idea.

If you want this it should be hidden behind a `openFirewall` option that is off by default.
