From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k40-whisperer: Add desktop item
Date: Fri, 28 Jul 2023 22:31:25 +0000
Message-ID: <245437.rc1278137252@nixpkgs.nixlore.dev>
In-Reply-To: <245437.patch.4ec52ba71f9a@nixpkgs.nixlore.dev>
References: <245437@nixpkgs.nixlore.dev> <245437.patch.4ec52ba71f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245437#discussion_r1278137252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/k40-whisperer/default.nix b/pkgs/applications/misc/k40-whisperer/default.nix
> @@ -46,14 +58,21 @@ in stdenv.mkDerivation rec {
>  
>      mkdir -p $out/bin
>      mkdir -p $out/lib/udev/rules.d
> +    mkdir -p $out/share/icons/hicolor/128x128/apps
> +    mkdir -p "$out/share/applications"
>  
>      ln -s ${udevRule} $out/lib/udev/rules.d/97-k40-whisperer.rules
> +    ln -s "${desktopItem}/share/applications/k40-whisperer.desktop" "$out/share/applications/k40-whisperer.desktop"

Please use copyDesktopItems instead
