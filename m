From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oranchelo-icon-theme: 0.8.0.1 -> 0.9.0
Date: Thu, 11 Aug 2022 09:56:25 +0000
Message-ID: <182797.rc943306076@nixpkgs.nixlore.dev>
In-Reply-To: <182797.patch.a699e5e1ef62@nixpkgs.nixlore.dev>
References: <182797@nixpkgs.nixlore.dev> <182797.patch.a699e5e1ef62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182797#discussion_r943306076
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/oranchelo-icon-theme/default.nix b/pkgs/data/icons/oranchelo-icon-theme/default.nix
> @@ -22,9 +22,18 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +  ];
> +
> +  postInstall = ''
> +    # space in icon name causes gtk-update-icon-cache to fail
> +    mv "$out/share/icons/Oranchelo/apps/scalable/ grsync.svg" "$out/share/icons/Oranchelo/apps/scalable/grsync.svg"
> +
> +    for theme in $out/share/icons/*; do
> +      gtk-update-icon-cache $theme

```suggestion
      gtk-update-icon-cache "$theme"
```
