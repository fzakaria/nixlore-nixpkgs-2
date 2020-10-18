From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Sun, 18 Oct 2020 00:18:42 +0000
Message-ID: <100871.rc506998455@nixpkgs.nixlore.dev>
In-Reply-To: <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev> <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#discussion_r506998455
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,123 @@
> [...]
> +    systemd.packages = [ pkgs.ipfs-cluster pkgs.coreutils ];
> +
> +    systemd.services.ipfs-cluster-init = {
> +      path = [ "/run/wrappers" pkgs.ipfs-cluster ];
> +      environment = {
> +        IPFS_CLUSTER_PATH = cfg.dataDir;
> +        CLUSTER_SECRET = if (cfg.secret != null) then
> +          cfg.secret elseif (secretFile != null) readFile cfg.secretFile

This invocation of `readFile` will pull your secrets file into the nix store, which we don't want.
