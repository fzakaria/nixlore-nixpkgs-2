From: "lordcirth" <lordcirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Thu, 18 Mar 2021 23:43:47 +0000
Message-ID: <100871.rc597314036@nixpkgs.nixlore.dev>
In-Reply-To: <100871.rc596393068@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev> <100871.rc596393068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#discussion_r597314036
X-GitHub-Login: lordcirth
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

It's a peer-to-peer service; it's expected that peers can connect. If enough other peers are available in the configured cluster, it should work without an open port, but not as well. In many configurations it just won't do anything without an open port.
