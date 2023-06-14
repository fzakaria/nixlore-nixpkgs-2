From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Wed, 14 Jun 2023 23:00:11 +0000
Message-ID: <237838.rc1230252647@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1230252647
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -428,7 +454,36 @@ in
> [...]
> +                "Usually in format `/var/lib/postgresql/<version>`";
> +            };
> +          };
> +        });
> +        default = [];
> +        description = lib.mdDoc
> +          "List of postgres versions we support upgrading from";
> +      };

@tm-drtina Because this always upgrades to the final data directory, should this be a single package/dir pair?

I am not as familiar as you why multiple might be desired.
```suggestion
      upgradeFrom.package = mkOption {
        type = types.package;
        description = lib.mdDoc "Package to upgrade from";
      };
      upgradeFrom.dataDir = mkOption {
        type = types.str;
        example = "/var/lib/postgresql/11";
        description = lib.mdDoc
          "Usually in format `/var/lib/postgresql/<version>`";
       };
```
