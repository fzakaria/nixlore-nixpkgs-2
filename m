From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: Support for nested yarn workspaces
Date: Thu, 09 Nov 2023 10:05:21 +0000
Message-ID: <158633.rc1387774909@nixpkgs.nixlore.dev>
In-Reply-To: <158633.patch.58fc3ac5cf19@nixpkgs.nixlore.dev>
References: <158633@nixpkgs.nixlore.dev> <158633.patch.58fc3ac5cf19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158633#discussion_r1387774909
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -196,7 +196,15 @@ in rec {
>      # Path -> PathGlob -> [Path]
>      expandGlob = base: glob: expandGlobList base (splitGlob glob);
>  
> -    packagePaths = lib.concatMap (expandGlob src) packageGlobs;
> +    validPackage = path:
> +      let
> +        packageJSON = path+"/package.json";

nit: I personally prefer this expression:


```suggestion
        packageJSON = "${path}/package.json";
```
