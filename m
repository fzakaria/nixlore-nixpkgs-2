From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake/lib.nixosSystem: add `_file`-keys for error-location if needed
Date: Tue, 13 Jul 2021 17:22:37 +0000
Message-ID: <129924.rc668967164@nixpkgs.nixlore.dev>
In-Reply-To: <129924.patch.e14c24593420@nixpkgs.nixlore.dev>
References: <129924@nixpkgs.nixlore.dev> <129924.patch.e14c24593420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129924#discussion_r668967164
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -47,8 +47,16 @@
> [...]
> +                  (builtins.unsafeGetAttrPos "modules" args).file;
>                in
> -              modules ++ [
> +              (map (m:
> +                {
> +                  _file = moduleDeclarationFile;
> +                  imports = [ m ];
> +                }

```suggestion
                })
```
