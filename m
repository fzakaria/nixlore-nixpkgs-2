From: "tomaskala" <tomaskala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Thu, 15 Jun 2023 11:32:49 +0000
Message-ID: <237838.rc1230872287@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1230252647@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1230252647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1230872287
X-GitHub-Login: tomaskala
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

I think the idea was to support multiple machines, each possibly running a different postgres version. This way, we could upgrade all of them to the same version with a single configuration. For a single machine, it might be confusing.

To be honest, I'd also prefer a single package & directory to upgrade from. If we decide to keep the list version, I'd add more description why that's useful and how to use it when upgrading just a single machine.
