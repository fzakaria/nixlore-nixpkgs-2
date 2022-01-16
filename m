From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumina.lumina: add code specific to NixOS
Date: Sun, 16 Jan 2022 22:06:54 +0000
Message-ID: <154757.rc785512688@nixpkgs.nixlore.dev>
In-Reply-To: <154757.patch.ca788f07734f@nixpkgs.nixlore.dev>
References: <154757@nixpkgs.nixlore.dev> <154757.patch.ca788f07734f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154757#discussion_r785512688
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lumina/lumina/default.nix b/pkgs/desktops/lumina/lumina/default.nix
> @@ -53,16 +70,26 @@ mkDerivation rec {
> [...]
> -    # TODO: write a complete NixOS setup?
> -    cp -a src-qt5/core/libLumina/LuminaOS-Gentoo.cpp src-qt5/core/libLumina/LuminaOS-NixOS.cpp
> -  '';
> -
>    postPatch = ''
> +    # Fix file paths in NixOS distribution specific source code
> +    acpi="${acpi}/bin/acpi" \
> +      amixer="${alsa-utils}/bin/amixer" \

I think it would be easier if we used substituteAll in patchPhase with inherits.
