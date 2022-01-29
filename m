From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix duplicate Django drv
Date: Sat, 29 Jan 2022 03:02:55 +0000
Message-ID: <156520.rc794989590@nixpkgs.nixlore.dev>
In-Reply-To: <156520.patch.209391e11e17@nixpkgs.nixlore.dev>
References: <156520@nixpkgs.nixlore.dev> <156520.patch.209391e11e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156520#discussion_r794989590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/archivebox/default.nix b/pkgs/applications/misc/archivebox/default.nix
> @@ -22,6 +22,9 @@ let
>        sha256 = "sha256-Ms55Lum2oMu+w0ASPiKayfdl3/jCpK6SR6FLK6OjZac=";
>      };
>    });
> +  django-extensions' = django-extensions.overrideAttrs (oldAttrs: rec {
> +    propagatedBuildInputs = [];
> +  });

```suggestion
  django-extensions' = django-extensions.override { django = django_3'; };
```
otherwise we might clear other dependencies
