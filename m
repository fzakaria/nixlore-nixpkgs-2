From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] webkitgtk: Fix Darwin issues
Date: Mon, 07 Jun 2021 19:00:51 +0000
Message-ID: <126101.rc646863147@nixpkgs.nixlore.dev>
In-Reply-To: <126101.rc646849718@nixpkgs.nixlore.dev>
References: <126101@nixpkgs.nixlore.dev> <126101.rc646849718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126101#discussion_r646863147
X-GitHub-Login: midchildan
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

To encourage people to actually run it when creating PRs by improving discoverability.

It looks like I got the source path wrong however, and it's actually `libexec/webkit2gtk-4.0/MiniBrowser`. It took a while to figure out because of the time it takes to compile WebKit.
