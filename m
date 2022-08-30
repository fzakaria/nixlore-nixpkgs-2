From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: streamline HA setup
Date: Tue, 30 Aug 2022 05:24:17 +0000
Message-ID: <185231.rc958017994@nixpkgs.nixlore.dev>
In-Reply-To: <185231.patch.60e0d3d73670@nixpkgs.nixlore.dev>
References: <185231@nixpkgs.nixlore.dev> <185231.patch.60e0d3d73670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185231#discussion_r958017994
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -33,15 +33,40 @@ in
> [...]
> +      description = lib.mdDoc ''
> +        Initialize a cluster if k3s is started for the first time.
> +
> +        If the cluster is already initialized, this option has no effect.
> +
> +        This option only makes sense in a server that is not connecting to another server.
> +
> +        If you are configuring an HA cluster, the 1st server must be configured

"an HA cluster" to "an HA cluster with an embedded DB" maybe? I know the doc comment's also already a bit wordy, but the other type of HA (external datastore) doesn't use the cluster-init flag at all.
