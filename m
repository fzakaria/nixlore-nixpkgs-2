From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vector: allow package override
Date: Wed, 08 Mar 2023 07:42:21 +0000
Message-ID: <204295.rc1129067283@nixpkgs.nixlore.dev>
In-Reply-To: <204295.patch.e90fbce7a93d@nixpkgs.nixlore.dev>
References: <204295@nixpkgs.nixlore.dev> <204295.patch.e90fbce7a93d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204295#discussion_r1129067283
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
> @@ -8,6 +8,13 @@ in
> [...]
>      enable = mkEnableOption (lib.mdDoc "Vector");
>  
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.vector;
> +      defaultText = literalExpression "pkgs.vector";
> +      description = lib.mdDoc "Vector package to use";
> +    };

```suggestion
    package = mkPackageOptionMD pkgs "vector";
```
