From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mame-tools: init at 0.249
Date: Wed, 09 Nov 2022 08:51:34 +0000
Message-ID: <200300.rc1017637773@nixpkgs.nixlore.dev>
In-Reply-To: <200300.patch.b89efbd9a45a@nixpkgs.nixlore.dev>
References: <200300@nixpkgs.nixlore.dev> <200300.patch.b89efbd9a45a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200300#discussion_r1017637773
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
> @@ -138,18 +140,26 @@ stdenv.mkDerivation rec {
> [...]
> +
> +    # mame
>      mkdir -p ${dest}
>      mv build/release/*/Release/mame/* ${dest}
>  
> -    mkdir -p $out/bin
> -    find ${dest} -maxdepth 1 -executable -type f -exec mv -t $out/bin {} \;
> -    install -Dm755 src/osd/sdl/taputil.sh $out/bin/taputil.sh

Removed since other distros (e.g. Arch) doesn't package it and it is a really simple script that only works in a very specific case. If someone wants to use it, I think they can grab from the source code.
