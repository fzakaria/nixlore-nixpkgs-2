From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/k3s: streamline HA setup
Date: Sat, 06 Aug 2022 14:03:37 +0000
Message-ID: <185231.rc939532322@nixpkgs.nixlore.dev>
In-Reply-To: <185231.patch.60e0d3d73670@nixpkgs.nixlore.dev>
References: <185231@nixpkgs.nixlore.dev> <185231.patch.60e0d3d73670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185231#discussion_r939532322
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -33,15 +33,38 @@ in
> [...]
>        example = "https://10.0.0.10:6443";
>        default = "";
>      };
>  
> +    clusterInit = mkOption {
> +      type = types.bool;
> +      default = cfg.role == "server";
> +      example = false;

```suggestion
      defaultText = "false";
      example = false;
```
