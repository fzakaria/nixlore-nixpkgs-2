From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalprotect-openconnect: 1.4.1 -> 1.4.5
Date: Wed, 01 Jun 2022 01:30:02 +0000
Message-ID: <175551.rc886248861@nixpkgs.nixlore.dev>
In-Reply-To: <175551.rc886223355@nixpkgs.nixlore.dev>
References: <175551@nixpkgs.nixlore.dev> <175551.rc886223355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175551#discussion_r886248861
X-GitHub-Login: jerith666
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

Good question.  It looks like https://github.com/yuezk/GlobalProtect-openconnect/wiki/Configuration was introduced in `1.4.3`.  Probably this is something we should add support for in `nixos/modules/services/networking/globalprotect-vpn.nix`.  But, I don't think I would hold up this version bump for it, esp. since there are security fixes in here.
