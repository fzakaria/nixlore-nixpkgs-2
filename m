From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] controku: init at 1.1.0
Date: Sat, 23 Sep 2023 22:15:49 +0000
Message-ID: <256009.rc1335073367@nixpkgs.nixlore.dev>
In-Reply-To: <256009.patch.8a918ddc4895@nixpkgs.nixlore.dev>
References: <256009@nixpkgs.nixlore.dev> <256009.patch.8a918ddc4895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256009#discussion_r1335073367
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/controku/package.nix b/pkgs/by-name/co/controku/package.nix
> @@ -0,0 +1,11 @@
> [...]
> +, gtk3
> +}:
> +
> +with python3Packages;
> +toPythonApplication (controku.overrideAttrs (old: {
> +  nativeBuildInputs = old.nativeBuildInputs ++ [ wrapGAppsHook gobject-introspection ];
> +  propagatedBuildInputs = old.propagatedBuildInputs ++ [ gtk3 appdirs pygobject3 ];
> +}))

```suggestion
{ python3Packages
}:

python3Packages.toPythonApplication (controku.override { buildApplication = true; })
```
