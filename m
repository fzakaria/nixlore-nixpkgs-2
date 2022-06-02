From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] sourcehut : fixes and updates
Date: Thu, 02 Jun 2022 10:39:09 +0000
Message-ID: <173678.rc887812832@nixpkgs.nixlore.dev>
In-Reply-To: <173678.patch.338b69586924@nixpkgs.nixlore.dev>
References: <173678@nixpkgs.nixlore.dev> <173678.patch.338b69586924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173678#discussion_r887812832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/lists.nix b/pkgs/applications/version-management/sourcehut/lists.nix
> @@ -8,23 +9,31 @@
> [...]
> -    patches/redis-socket/lists/0001-Revert-Add-webhook-queue-monitoring.patch
> -  ];
> +  listssrht-api = buildGoModule ({
> +    inherit src version;
> +    pname = "listssrht-api";
> +    modRoot = "api";
> +    vendorSha256 = "sha256-xnmMkRSokbhWD+kz0XQ9AinYdm6/50FRBISURPvlzD0=";
> +  } // import ./fix-gqlgen-trimpath.nix {inherit unzip;});

```suggestion
  } // import ./fix-gqlgen-trimpath.nix { inherit unzip; });
```
