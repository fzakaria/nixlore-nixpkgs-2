From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: fix uncopied resolutions field
Date: Sat, 08 Apr 2023 15:40:54 +0000
Message-ID: <214952.rc1161126338@nixpkgs.nixlore.dev>
In-Reply-To: <214952.patch.6bf78d8d3d07@nixpkgs.nixlore.dev>
References: <214952@nixpkgs.nixlore.dev> <214952.patch.6bf78d8d3d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214952#discussion_r1161126338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -99,9 +99,17 @@ in rec {
>            ""
>        ) (builtins.attrNames pkgConfig));
>  
> -      workspaceJSON = pkgs.writeText
> -        "${name}-workspace-package.json"
> -        (builtins.toJSON { private = true; workspaces = ["deps/**"]; resolutions = packageResolutions; }); # scoped packages need second splat
> +      # build-time JSON generation to avoid IFD as per @SuperSandro2000's request

```suggestion
      # build-time JSON generation to avoid IFD
```
