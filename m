From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/documentation.man.mandb: Add skipPackages option, and include nixos-version
Date: Sat, 14 Jan 2023 21:15:09 +0000
Message-ID: <209939.rc1070421750@nixpkgs.nixlore.dev>
In-Reply-To: <209939.patch.c5bc190c6367@nixpkgs.nixlore.dev>
References: <209939@nixpkgs.nixlore.dev> <209939.patch.c5bc190c6367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209939#discussion_r1070421750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
> @@ -13,11 +13,21 @@ in
> [...]
>  
> +      skipPackages = lib.mkOption {
> +        type = lib.types.listOf lib.types.package;
> +        default = [];
> +        internal = true;
> +        description = lib.mdDoc ''
> +          Packages to *not* include in the man-db. Mostly used to avoid rebuilds due to
> +          changes to nixos-rebuild.

```suggestion
          Packages to *not* include in the man-db.
          This can be useful to avoid unnecessary rebuilds for packages that change frequently like nixos-rebuild.
```
