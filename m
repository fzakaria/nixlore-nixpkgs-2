From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] globalprotect-openconnect: 1.4.1 -> 1.4.5
Date: Wed, 01 Jun 2022 01:31:29 +0000
Message-ID: <175551.rc886249320@nixpkgs.nixlore.dev>
In-Reply-To: <175551.rc886223355@nixpkgs.nixlore.dev>
References: <175551@nixpkgs.nixlore.dev> <175551.rc886223355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175551#discussion_r886249320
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

There is a file at `$out/etc/gpservice/gp.conf` with what appears to be sensible default (i.e. no-op) contents, though, FWIW.
