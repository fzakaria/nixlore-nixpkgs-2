From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/v2ray: add an option for specifying v2ray package used in the systemd service
Date: Thu, 07 Oct 2021 11:48:12 +0000
Message-ID: <133700.rc724103232@nixpkgs.nixlore.dev>
In-Reply-To: <133700.patch.e4dd32f67e57@nixpkgs.nixlore.dev>
References: <133700@nixpkgs.nixlore.dev> <133700.patch.e4dd32f67e57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133700#discussion_r724103232
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2ray.nix b/nixos/modules/services/networking/v2ray.nix
> @@ -16,6 +16,15 @@ with lib;
>          '';
>        };
>  
> +      package = mkOption {
> +        type = types.package;
> +        default = pkgs.v2ray;
> +        defaultText = "pkgs.v2ray";

```suggestion
        defaultText = literalExpression "pkgs.v2ray";
```
