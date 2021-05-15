From: "lordcirth" <lordcirth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Sat, 15 May 2021 14:32:11 +0000
Message-ID: <100871.rc632956346@nixpkgs.nixlore.dev>
In-Reply-To: <100871.rc632955411@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev> <100871.rc632955411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#discussion_r632956346
X-GitHub-Login: lordcirth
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

No, this starts the ipfs-cluster daemon. You would usually want to enable the ipfs daemon as well, but it's not a hard dependency as you could be running ipfs via a different module, in a separate container, etc.
