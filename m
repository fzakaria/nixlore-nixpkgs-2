From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] [WIP] ipfs-cluster: systemd service
Date: Sun, 18 Oct 2020 00:16:29 +0000
Message-ID: <100871.rc506998323@nixpkgs.nixlore.dev>
In-Reply-To: <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
References: <100871@nixpkgs.nixlore.dev> <100871.patch.97fdc3d91502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100871#discussion_r506998323
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,123 @@
> [...]
> +    environment.variables.IPFS_CLUSTER_PATH = cfg.dataDir;
> +
> +    systemd.tmpfiles.rules =
> +      [ "d '${cfg.dataDir}' - ${cfg.user} ${cfg.group} - -" ];
> +
> +    systemd.packages = [ pkgs.ipfs-cluster pkgs.coreutils ];
> +
> +    systemd.services.ipfs-cluster-init = {

Could this entire service could be replaced with an `ExecStartPre`?
