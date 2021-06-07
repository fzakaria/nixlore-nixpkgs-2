From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] webkitgtk: Fix Darwin issues
Date: Mon, 07 Jun 2021 18:32:32 +0000
Message-ID: <126101.rc646845137@nixpkgs.nixlore.dev>
In-Reply-To: <126101.patch.f08fcc9c26b8@nixpkgs.nixlore.dev>
References: <126101@nixpkgs.nixlore.dev> <126101.patch.f08fcc9c26b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126101#discussion_r646845137
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -222,6 +230,17 @@ stdenv.mkDerivation rec {
>      sed 43i'#include <CommonCrypto/CommonCryptor.h>' -i Source/WTF/wtf/RandomDevice.cpp
>    '';
> 
> +  postInstall = ''
> +    mv $out/libexec/MiniBrowser $out/bin/MiniBrowser
> +    gappsWrapperArgsHook # FIXME: currently runs at preFixup
> +    wrapGApp $out/bin/MiniBrowser --argv0 MiniBrowser

Why not do this in `postFixup` then?
