From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Sun, 09 Jul 2023 13:32:18 +0000
Message-ID: <237838.rc1257484058@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1257484058
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -428,7 +454,43 @@ in
> [...]
> +              type = types.package;
> +              description = lib.mdDoc "Package to upgrade from";
> +            };
> +            dataDir = mkOption {
> +              type = types.path;
> +              default = "/var/lib/postgresql/${config.package.psqlSchema}";
> +              defaultText = literalExpression
> +                ''"/var/lib/postgresql/''${config.package.psqlSchema}"'';

```suggestion
              default = config.services.postgresql.dataDir;
              defaultText = literalExpression "config.services.postgresql.dataDir";
```
