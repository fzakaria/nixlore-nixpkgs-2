From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k40-whisperer: Add desktop item
Date: Fri, 28 Jul 2023 18:06:43 +0000
Message-ID: <245437.rc1277928031@nixpkgs.nixlore.dev>
In-Reply-To: <245437.patch.4ec52ba71f9a@nixpkgs.nixlore.dev>
References: <245437@nixpkgs.nixlore.dev> <245437.patch.4ec52ba71f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245437#discussion_r1277928031
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k40-whisperer/default.nix b/pkgs/applications/misc/k40-whisperer/default.nix
> @@ -46,14 +48,29 @@ in stdenv.mkDerivation rec {
>  
>      mkdir -p $out/bin
>      mkdir -p $out/lib/udev/rules.d
> +    mkdir -p $out/share/icons/hicolor/128x128/apps
> +    mkdir -p "$out/share/applications"
>  
>      ln -s ${udevRule} $out/lib/udev/rules.d/97-k40-whisperer.rules
> +    ln -s "$desktopItem/share/applications/k40whisperer.desktop" "$out/share/applications/k40whisperer.desktop"

Referencing variables before using this is weird, this confused me for a couple of minutes
