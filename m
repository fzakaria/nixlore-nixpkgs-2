From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: streamline HA setup
Date: Mon, 29 Aug 2022 16:03:02 +0000
Message-ID: <185231.rc957525415@nixpkgs.nixlore.dev>
In-Reply-To: <185231.rc957472684@nixpkgs.nixlore.dev>
References: <185231@nixpkgs.nixlore.dev> <185231.rc957472684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185231#discussion_r957525415
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -33,15 +33,40 @@ in
> [...]
> +      '';
>        example = "https://10.0.0.10:6443";
>        default = "";
>      };
>  
> +    clusterInit = mkOption {
> +      type = types.bool;
> +      default = cfg.role == "server";

The host abstraction model we are using comes short to cluster. While we can describe a host properly, it ain't what the user actually wants. While I don't have a perfect solution to this, I think we can still make things easier, as:

Update `roles` option to account for HA:
`master` has (automatically) clusterInit true, rejects serverAddr.
`replica` rejects clusterInit, requires master's serverAddr.
`nodes` rejects clusterInit, requires IPs from both master & replica in serverAddr (Right? I need to confirm this.).

Then infer and warn accordingly and ~~hide~~ infer `clusterInit` option.

(Humm... I will think more about this.)
