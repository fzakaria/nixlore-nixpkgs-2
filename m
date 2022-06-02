From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] sourcehut : fixes and updates
Date: Thu, 02 Jun 2022 10:39:31 +0000
Message-ID: <173678.rc887813096@nixpkgs.nixlore.dev>
In-Reply-To: <173678.patch.9d4be234f24c@nixpkgs.nixlore.dev>
References: <173678@nixpkgs.nixlore.dev> <173678.patch.9d4be234f24c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173678#discussion_r887813096
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/pages.nix b/pkgs/applications/version-management/sourcehut/pages.nix
> @@ -27,4 +28,6 @@ buildGoModule rec {
>      license = licenses.agpl3Only;
>      maintainers = with maintainers; [ eadwu ];
>    };
> -}
> +  # There is no ./loaders but this does not cause troubles
> +  # to go generate
> +} // import ./fix-gqlgen-trimpath.nix {inherit unzip;})

```suggestion
} // import ./fix-gqlgen-trimpath.nix { inherit unzip; })
```
