From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: Init module Waydroid
Date: Sat, 16 Oct 2021 16:17:30 +0000
Message-ID: <141076.rc730282570@nixpkgs.nixlore.dev>
In-Reply-To: <141076.patch.7e76b12d57ba@nixpkgs.nixlore.dev>
References: <141076@nixpkgs.nixlore.dev> <141076.patch.7e76b12d57ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141076#discussion_r730282570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/waydroid.nix b/nixos/modules/virtualisation/waydroid.nix
> @@ -0,0 +1,63 @@
> [...]
> +    enable = mkEnableOption "Waydroid";
> +  };
> +
> +  config = mkIf cfg.enable {
> +
> +    assertions = singleton {
> +      assertion =
> +        versionAtLeast (getVersion config.boot.kernelPackages.kernel) "4.18";

```suggestion
      assertion = versionAtLeast (getVersion config.boot.kernelPackages.kernel) "4.18";
```
