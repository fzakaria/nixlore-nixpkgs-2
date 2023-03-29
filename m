From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/loki: add `package` option
Date: Wed, 29 Mar 2023 14:14:38 +0000
Message-ID: <223754.rc1152015327@nixpkgs.nixlore.dev>
In-Reply-To: <223754.patch.f8f3eb7a4808@nixpkgs.nixlore.dev>
References: <223754@nixpkgs.nixlore.dev> <223754.patch.f8f3eb7a4808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223754#discussion_r1152015327
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
> @@ -22,6 +22,13 @@ in {
> [...]
>      };
>  
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.grafana-loki;
> +      defaultText = lib.literalExpression "pkgs.grafana-loki";
> +      description = lib.mdDoc "Package to use.";
> +    };

```suggestion
    package = lib.mkPackageOptionMD pkgs "grafana-loki" { };
```
