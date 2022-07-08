From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] streamdeck-ui: init at 2.0.4
Date: Fri, 08 Jul 2022 18:40:04 +0000
Message-ID: <177240.rc917058676@nixpkgs.nixlore.dev>
In-Reply-To: <177240.patch.db326782c8eb@nixpkgs.nixlore.dev>
References: <177240@nixpkgs.nixlore.dev> <177240.patch.db326782c8eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177240#discussion_r917058676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyside2/default.nix b/pkgs/development/python-modules/pyside2/default.nix
> @@ -24,14 +24,23 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = with qt5; [
> +  buildInputs = (with qt5; [
>      qtbase qtxmlpatterns qtmultimedia qttools qtx11extras qtlocation qtscript
>      qtwebsockets qtwebengine qtwebchannel qtcharts qtsensors qtsvg
> +  ])
> +  ++ [
> +    pythonPackages.setuptools
>    ];

```suggestion
  ]) ++ [
    python.pkgs.setuptools
  ];
```
