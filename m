From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 20:17:12 +0000
Message-ID: <140669.rc778361677@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.d09cddd6d02c@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.d09cddd6d02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778361677
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/containers-next/default.nix b/nixos/modules/virtualisation/containers-next/default.nix
> @@ -0,0 +1,571 @@
> [...]
> +    (mkIf (!config.sharedNix) {
> +      extraDrvConfig = let
> +        info = pkgs.closureInfo {
> +          rootPaths = [ container.config.system.build.toplevel ];
> +        };
> +      in pkgs.runCommand "bindmounts.nspawn" { }
> +        ''
> +          touch $out

```suggestion
```
file is already created with the redirect below or is there anything different about this?
