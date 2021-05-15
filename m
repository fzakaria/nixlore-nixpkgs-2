From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Sat, 15 May 2021 14:23:04 +0000
Message-ID: <100871.rc632955411@nixpkgs.nixlore.dev>
In-Reply-To: <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev> <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#discussion_r632955411
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,115 @@
> [...]
> +  ###### interface
> +
> +  options = {
> +
> +    services.ipfs-cluster = {
> +
> +      enable = mkEnableOption
> +        "Pinset orchestration for IPFS - requires ipfs daemon to be useful";

This reads like I'd have to do something with `ipfs daemon` to make this work, but the daemon is started by this service, right?

While the first paragraph from their [repo](https://github.com/ipfs/ipfs-cluster) is not all that much more informative, it at least contains more information to understand what this is even about:
> IPFS Cluster provides data orchestration across a swarm of IPFS daemons by allocating, replicating and tracking a global pinset distributed among multiple peers.
