From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Port meson projects away from buildRustPackage
Date: Sun, 14 Mar 2021 16:54:43 +0000
Message-ID: <116324.rc593929537@nixpkgs.nixlore.dev>
In-Reply-To: <116324.patch.4853c6369d5f@nixpkgs.nixlore.dev>
References: <116324@nixpkgs.nixlore.dev> <116324.patch.4853c6369d5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116324#discussion_r593929537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/contrast/default.nix b/pkgs/applications/accessibility/contrast/default.nix
> @@ -39,6 +44,9 @@ rustPlatform.buildRustPackage rec {
> [...]
>      pkg-config
>      python3
> +    rustPlatform.rust.cargo
> +    rustPlatform.cargoSetupHook
> +    rustPlatform.rust.rustc
>      wrapGAppsHook
>      glib # for glib-compile-resources
>    ];

```suggestion
    wrapGAppsHook
    glib # for glib-compile-resources
  ] ++ (with rustPlatform; [
    rust.cargo
    cargoSetupHook
    rust.rustc
  ];
```

This could be done for all 4 packages.
