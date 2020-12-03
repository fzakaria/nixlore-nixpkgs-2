From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-mozc: 2.23.2815.102 -> 2.23.4206.102
Date: Thu, 03 Dec 2020 09:05:18 +0000
Message-ID: <105767.rc534974259@nixpkgs.nixlore.dev>
In-Reply-To: <105767.patch.d95f55e5e3fe@nixpkgs.nixlore.dev>
References: <105767@nixpkgs.nixlore.dev> <105767.patch.d95f55e5e3fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105767#discussion_r534974259
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-mozc/default.nix
> @@ -21,32 +22,22 @@ in clangStdenv.mkDerivation rec {
>      maintainers  = with maintainers; [ gebner ericsagnes ];
>    };
>  
> -  nativeBuildInputs = [ which ninja python gyp pkgconfig qt5.wrapQtAppsHook ];
> +  nativeBuildInputs = [ which ninja python python37Packages.six gyp pkgconfig qt5.wrapQtAppsHook ];

```suggestion
  nativeBuildInputs = [ which ninja python3Packages.python python3Packages.six gyp pkgconfig qt5.wrapQtAppsHook ];
```
Otherwise the versions of the python interpreter and the six module could be different.
