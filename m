From: "jsoo1" <jsoo1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Thu, 15 Jun 2023 17:01:01 +0000
Message-ID: <237838.rc1231315691@nixpkgs.nixlore.dev>
In-Reply-To: <237838.rc1230252647@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.rc1230252647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1231315691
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

I think I agree that the single option is probably better. For multiple hosts, they can be overridden with `lib.mkOverride` and friends.
