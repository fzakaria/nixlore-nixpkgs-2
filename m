From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tpmmanager: fix build, switch to Qt5
Date: Fri, 13 May 2022 14:44:30 +0000
Message-ID: <172833.rc872479560@nixpkgs.nixlore.dev>
In-Reply-To: <172833.patch.4a18eff46c59@nixpkgs.nixlore.dev>
References: <172833@nixpkgs.nixlore.dev> <172833.patch.4a18eff46c59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172833#discussion_r872479560
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tpmmanager/default.nix b/pkgs/applications/misc/tpmmanager/default.nix
> @@ -8,12 +8,20 @@ stdenv.mkDerivation rec {
> [...]
> +      sha256 = "sha256-iNuMn8S+vqjE5xsdxbA1fIs/2ApLLEsJw4XYfWOmSGA=";
> +    })
> +  ];
>  
> -  buildInputs = [ qt4 trousers ];
> +  nativeBuildInputs = [ qt5.qmake wrapQtAppsHook ];
> +
> +  buildInputs = [ qt5.qtbase trousers ];

```suggestion
  nativeBuildInputs = [ qmake wrapQtAppsHook ];

  buildInputs = [ qtbase trousers ];
```
