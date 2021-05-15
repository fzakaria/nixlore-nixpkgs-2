From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Sat, 15 May 2021 14:17:24 +0000
Message-ID: <100871.rc632954793@nixpkgs.nixlore.dev>
In-Reply-To: <100871.rc577629802@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev> <100871.rc577629802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#discussion_r632954793
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,115 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +
> +      wants = [ "ipfs-cluster-init.service" ];
> +      after = [ "ipfs-cluster-init.service" ];
> +
> +      serviceConfig = {
> +        ExecStart =
> +          [ "" "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service daemon" ];

Could you add a comment then, and link to the source that states this? Would help a lot when surfing through code.
