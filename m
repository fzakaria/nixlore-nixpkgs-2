From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] optifinePackages: update versions, refactor version generation
Date: Tue, 20 Sep 2022 20:36:48 +0000
Message-ID: <192041.rc975792187@nixpkgs.nixlore.dev>
In-Reply-To: <192041.patch.6de2d274fb51@nixpkgs.nixlore.dev>
References: <192041@nixpkgs.nixlore.dev> <192041.patch.6de2d274fb51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192041#discussion_r975792187
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/minecraft/optifine/default.nix b/pkgs/tools/games/minecraft/optifine/default.nix
> @@ -1,67 +1,10 @@
> [...]
> -
> -  optifine_1_7_10 = callPackage ./generic.nix {
> -    version = "1.7.10_HD_U_E7";
> -    sha256 = "sha256-i82dg94AGgWR9JgQXzafBwxH0skZJ3TVpbafZG5E+rQ=";
> -  };
> -}
> +recurseIntoAttrs (
> +  builtins.mapAttrs



```suggestion
  lib.mapAttrs
```
With that a fallback implementation from `lib` is used on older nix revisions.
