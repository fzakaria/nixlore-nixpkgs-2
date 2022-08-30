From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: streamline HA setup
Date: Tue, 30 Aug 2022 05:22:47 +0000
Message-ID: <185231.rc958017303@nixpkgs.nixlore.dev>
In-Reply-To: <185231.rc957472684@nixpkgs.nixlore.dev>
References: <185231@nixpkgs.nixlore.dev> <185231.rc957472684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185231#discussion_r958017303
X-GitHub-Login: euank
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

I'm not totally sure.

The "roles" thing is there because the upstream docs and installation instructions talk a lot about "agent" vs "server".

Ideally, I'd like to keep our concepts as close to the upstream k3s docs so that those docs can help someone figure out how to use the nixos module too.

For consistency with [upstream docs](https://rancher.com/docs/k3s/latest/en/installation/ha-embedded/), I think I'd prefer to expose `clusterInit` over adding a new replica role to mask over it.

I haven't thought enough about the UX to be completely certain.
