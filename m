From: "Alper-Celik" <Alper-Celik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-desktop: add missing gsettings schemas on kaccess
Date: Tue, 18 Jul 2023 13:17:09 +0000
Message-ID: <243088.rc1266761221@nixpkgs.nixlore.dev>
In-Reply-To: <243088.rc1263878242@nixpkgs.nixlore.dev>
References: <243088@nixpkgs.nixlore.dev> <243088.rc1263878242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243088#discussion_r1266761221
X-GitHub-Login: Alper-Celik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-desktop/default.nix b/pkgs/desktops/plasma-5/plasma-desktop/default.nix
> @@ -122,19 +129,20 @@ mkDerivation {
> [...]
>      sed -i "''${!outputBin}/share/plasma/shells/org.kde.plasma.desktop/contents/defaults" \
>          -e 's/Containment=org.kde.desktopcontainment/Containment=org.kde.plasma.folder/'
>    '';
> +  postFixup = ''
> +    # put in postFixup for preventing wrapQtAppsHook wrapping wrapper wrapper
> +
> +    # wrap kacces with wrapped gsettings so it can access accessibility schemas
> +    # double wrapping kaccess here because wrapping everything in plasma-desktop with qtWrapperArgs would be overkill

is there any other reason to avoid double wrapping than it is being hacky and adding unnecessary indirection ?
