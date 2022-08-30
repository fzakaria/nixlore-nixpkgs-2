From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: streamline HA setup
Date: Tue, 30 Aug 2022 05:28:44 +0000
Message-ID: <185231.rc958020275@nixpkgs.nixlore.dev>
In-Reply-To: <185231.patch.60e0d3d73670@nixpkgs.nixlore.dev>
References: <185231@nixpkgs.nixlore.dev> <185231.patch.60e0d3d73670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185231#discussion_r958020275
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -33,15 +33,40 @@ in
> [...]
> +      type = types.bool;
> +      default = cfg.role == "server";
> +      defaultText = literalExpression ''cfg.role == "server"'';
> +      example = false;
> +      description = lib.mdDoc ''
> +        Initialize a cluster if k3s is started for the first time.
> +
> +        If the cluster is already initialized, this option has no effect.

From [the docs](https://rancher.com/docs/k3s/latest/en/installation/ha-embedded/#existing-clusters), it sounds like this does have an effect on existing clusters.

As it says:

> If you have an existing cluster using the default embedded SQLite database, you can convert it to etcd by simply restarting your K3s server with the --cluster-init flag

Since I think sqlite is / has-been the default, that means many existing clusters will be using it, and adding this default will migrate them forward to etcd.

The upstream default is still sqlite, and you have to opt-in to etcd, so I feel like that's the better default for us.
