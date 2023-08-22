From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtwayland: Fix cross
Date: Tue, 22 Aug 2023 03:59:47 +0000
Message-ID: <250522.rc1300876128@nixpkgs.nixlore.dev>
In-Reply-To: <250522.patch.2f755a79da06@nixpkgs.nixlore.dev>
References: <250522@nixpkgs.nixlore.dev> <250522.patch.2f755a79da06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250522#discussion_r1300876128
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/modules/qtwayland.nix b/pkgs/development/libraries/qt-5/modules/qtwayland.nix
> @@ -4,7 +4,7 @@ qtModule {
>    pname = "qtwayland";
>    qtInputs = [ qtbase qtquickcontrols ];
>    buildInputs = [ wayland ];
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [ pkg-config wayland ];

```suggestion
  nativeBuildInputs = [ pkg-config wayland-scanner ];
```


It should be possible to use `wayland-scanner,` which is an alias of `wayland.bin`

wayland-scanner will split from wayland in future：https://github.com/NixOS/nixpkgs/pull/214906
