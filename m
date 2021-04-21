From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] kicad: 5.1.9 -> 5.1.10; plus bunch of cleanup
Date: Wed, 21 Apr 2021 01:01:43 +0000
Message-ID: <119986.rc617131021@nixpkgs.nixlore.dev>
In-Reply-To: <119986.patch.e2661b00f7b8@nixpkgs.nixlore.dev>
References: <119986@nixpkgs.nixlore.dev> <119986.patch.e2661b00f7b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119986#discussion_r617131021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -193,14 +194,31 @@ stdenv.mkDerivation rec {
> [...]
>      "--set-default KISYSMOD ${footprints}/share/kicad/modules"
>      "--set-default KICAD_SYMBOL_DIR ${symbols}/share/kicad/library"
>      "--set-default KICAD_TEMPLATE_DIR ${templates}/share/kicad/template"
>      "--prefix KICAD_TEMPLATE_DIR : ${symbols}/share/kicad/template"
>      "--prefix KICAD_TEMPLATE_DIR : ${footprints}/share/kicad/template"
>    ]
> -  ++ optionals (with3d) [ "--set-default KISYS3DMOD ${packages3d}/share/kicad/modules/packages3d" ]
> +  ++ optionals (stable && with3d) [ "--set-default KISYS3DMOD ${packages3d}/share/kicad/modules/packages3d" ]

```suggestion
   ] ++ optionals (stable && with3d) [ "--set-default KISYS3DMOD ${packages3d}/share/kicad/modules/packages3d"
```
