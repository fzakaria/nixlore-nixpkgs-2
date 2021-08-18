From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-backgrounds: stable image paths
Date: Wed, 18 Aug 2021 03:22:39 +0000
Message-ID: <134509.rc690870871@nixpkgs.nixlore.dev>
In-Reply-To: <134509.patch.35279a22be2a@nixpkgs.nixlore.dev>
References: <134509@nixpkgs.nixlore.dev> <134509.patch.35279a22be2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134509#discussion_r690870871
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-backgrounds/default.nix b/pkgs/desktops/gnome/core/gnome-backgrounds/default.nix
> @@ -13,6 +13,9 @@ stdenv.mkDerivation rec {
>      updateScript = gnome.updateScript { packageName = "gnome-backgrounds"; attrPath = "gnome.gnome-backgrounds"; };
>    };
>  
> +  # Makes the database point to stable paths in /run/current-system/sw that don't decay whenever this package's hash changes.
> +  patches = [ ./stable-dir.patch ];

```suggestion
  patches = [
    # Makes the database point to stable paths in /run/current-system/sw that don't decay whenever this package's hash changes.
    ./stable-dir.patch
  ];
```
