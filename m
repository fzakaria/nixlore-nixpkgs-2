From: "tm-drtina" <tm-drtina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Thu, 06 Jul 2023 16:53:08 +0000
Message-ID: <237838.rc1254694691@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1254694691
X-GitHub-Login: tm-drtina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -428,7 +454,43 @@ in
> [...]
> +        type = types.nullOr (types.submodule ({ config, ... }: {
> +          options = {
> +            package = mkOption {
> +              type = types.package;
> +              description = lib.mdDoc "Package to upgrade from";
> +            };
> +            dataDir = mkOption {
> +              type = types.str;

should we be more restrictive? `dataDir` option is also `path`
```suggestion
              type = types.path;
```
