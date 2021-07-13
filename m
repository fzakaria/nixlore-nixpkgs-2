From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Tue, 13 Jul 2021 23:56:32 +0000
Message-ID: <124315.rc669185787@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc669170447@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc669170447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r669185787
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/no-title-bar/default.nix b/pkgs/desktops/gnome/extensions/no-title-bar/default.nix
> @@ -23,7 +23,10 @@ stdenv.mkDerivation rec {
>  
>    makeFlags = [ "INSTALLBASE=$(out)/share/gnome-shell/extensions" ];
>  
> -  uuid = "no-title-bar@jonaspoehler.de";
> +  passthru = {
> +    extensionUuid = "no-title-bar@jonaspoehler.de";
> +    extensionPortalSlug = "no-title-bar";

Not sure. Actually, I planned to add this to all extensions so that it's more consistent, but I didn't get to / was to lazy and there was no urgent need.
