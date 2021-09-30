From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtbase: add patch from 363880 to fix MySQL support
Date: Thu, 30 Sep 2021 15:22:19 +0000
Message-ID: <140019.rc719517020@nixpkgs.nixlore.dev>
In-Reply-To: <140019.patch.5fffa34329d9@nixpkgs.nixlore.dev>
References: <140019@nixpkgs.nixlore.dev> <140019.patch.5fffa34329d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140019#discussion_r719517020
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/5.15/default.nix b/pkgs/development/libraries/qt-5/5.15/default.nix
> @@ -111,6 +111,11 @@ let
>          url = "https://codereview.qt-project.org/gitweb?p=qt/qtbase.git;a=patch;h=049e14870c13235cd066758f29c42dc96c1ccdf8";
>          sha256 = "1cb2hwi859hds0fa2cbap014qaa7mah9p0rcxcm2cvj2ybl33qfc";
>        })
> +      (fetchpatch { # This can be removed when https://codereview.qt-project.org/c/qt/qtbase/+/363880/3 is included in an release.
> +        name = "qtbase-mysql-version-vs-functionality-check.patch";
> +        url = "https://codereview.qt-project.org/gitweb?p=qt/qtbase.git;a=patch;h=211369133cf40b2f522caaff259c19069ed23ca4";
> +        sha256 = "010dfqc33c6n4bzkvzhnzm7g1xlmnv4wjs22gjx9j982p1h7rgqy";

```suggestion
        sha256 = "19kq9h10qm344fpdqa9basrbzh1y5kr48c6jzz3nvk61pk4ja1k4";
```
don't use nix-prefetch-url here
