From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmltermwidget: 2018-11-24 -> unstable-2022-01-09
Date: Thu, 20 Jul 2023 21:14:02 +0000
Message-ID: <244503.rc1269973779@nixpkgs.nixlore.dev>
In-Reply-To: <244503.patch.e0c84a025640@nixpkgs.nixlore.dev>
References: <244503@nixpkgs.nixlore.dev> <244503.patch.e0c84a025640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244503#discussion_r1269973779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qmltermwidget/default.nix b/pkgs/development/libraries/qmltermwidget/default.nix
> @@ -28,7 +48,12 @@ stdenv.mkDerivation {
> [...]
>    '';
>  
> -  installFlags = [ "INSTALL_ROOT=$(out)" ];
> +  installFlags = [ "INSTALL_ROOT=${placeholder "out"}" ];
> +
> +  preInstall = ''
> +    mkdir -p $out/lib/qt-5.15.9/qml//QMLTermWidget/kb-layouts/
> +    touch $out/lib/qt-5.15.9/qml//QMLTermWidget/kb-layouts/macbook.keytab

The version number must be substituted
