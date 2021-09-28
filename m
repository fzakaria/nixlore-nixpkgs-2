From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gnomeExtensions: add patch framework and fix extensions
Date: Tue, 28 Sep 2021 20:31:01 +0000
Message-ID: <137131.rc717940188@nixpkgs.nixlore.dev>
In-Reply-To: <137131.patch.2c063fe250e0@nixpkgs.nixlore.dev>
References: <137131@nixpkgs.nixlore.dev> <137131.patch.2c063fe250e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137131#discussion_r717940188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix b/pkgs/desktops/gnome/extensions/buildGnomeExtension.nix
> @@ -36,9 +36,12 @@ let
> [...]
>      };
> -    buildCommand = ''
> +    dontBuild = true;
> +    installPhase = ''
> +      runHook preInstall
>        mkdir -p $out/share/gnome-shell/extensions/
> -      cp -r -T $src $out/share/gnome-shell/extensions/${uuid}
> +      cp -r -T . $out/share/gnome-shell/extensions/${uuid}

Why not use install?
