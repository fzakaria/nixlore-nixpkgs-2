From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] sourcehut : fixes and updates
Date: Thu, 02 Jun 2022 10:39:19 +0000
Message-ID: <173678.rc887812952@nixpkgs.nixlore.dev>
In-Reply-To: <173678.patch.61febf5cbc2f@nixpkgs.nixlore.dev>
References: <173678@nixpkgs.nixlore.dev> <173678.patch.61febf5cbc2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173678#discussion_r887812952
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/meta.nix b/pkgs/applications/version-management/sourcehut/meta.nix
> @@ -16,32 +16,34 @@
> [...]
> +  metasrht-api = buildGoModule ({
>      inherit src version;
>      pname = "metasrht-api";
> -    vendorSha256 = "sha256-8Ubrr9qRlgW2wsLHrPHwulSWLz+gp4VPcTvOZpg8TYM=";
> -  };
> +    modRoot = "api";
> +    vendorSha256 = "sha256-3s9PYUy4qS06zyTIRDvnAmhfrjVLBa/03Nu3tMcIReI=";
> +  } // import ./fix-gqlgen-trimpath.nix {inherit unzip;});

```suggestion
  } // import ./fix-gqlgen-trimpath.nix { inherit unzip; });
```
