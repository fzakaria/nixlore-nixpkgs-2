From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn2nix: Support for nested yarn workspaces
Date: Fri, 15 Apr 2022 18:18:12 +0000
Message-ID: <158633.rc851420515@nixpkgs.nixlore.dev>
In-Reply-To: <158633.patch.58fc3ac5cf19@nixpkgs.nixlore.dev>
References: <158633@nixpkgs.nixlore.dev> <158633.patch.58fc3ac5cf19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158633#discussion_r851420515
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -196,7 +196,15 @@ in rec {
> [...]
>  
> -    packagePaths = lib.concatMap (expandGlob src) packageGlobs;
> +    validPackage = path:
> +      let
> +        packageJSON = path+"/package.json";
> +        package = lib.importJSON packageJSON;
> +      in
> +        builtins.pathExists (path+"/package.json") &&

nit: maybe replace with `packageJSON`?
