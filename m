From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalprotect-openconnect: 1.4.1 -> 1.4.5
Date: Wed, 01 Jun 2022 00:12:05 +0000
Message-ID: <175551.rc886223355@nixpkgs.nixlore.dev>
In-Reply-To: <175551.patch.beb567ac2a83@nixpkgs.nixlore.dev>
References: <175551@nixpkgs.nixlore.dev> <175551.patch.beb567ac2a83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175551#discussion_r886223355
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/globalprotect-openconnect/default.nix b/pkgs/tools/networking/globalprotect-openconnect/default.nix
> @@ -21,6 +21,12 @@ stdenv.mkDerivation rec {
> [...]
>      substituteInPlace GPService/gpservice.h \
>        --replace /usr/local/bin/openconnect ${openconnect}/bin/openconnect;
> +    substituteInPlace GPClient/settingsdialog.ui \
> +      --replace /etc/gpservice/gp.conf $out/etc/gpservice/gp.conf;
> +    substituteInPlace GPService/gpservice.cpp \
> +      --replace /etc/gpservice/gp.conf $out/etc/gpservice/gp.conf;
> +    substituteInPlace GPService/CMakeLists.txt \
> +      --replace /etc/gpservice $out/etc/gpservice;

Are those the default configs or the ones being read at runtime or where the configs get written to?
