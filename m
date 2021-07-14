From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Wed, 14 Jul 2021 00:50:35 +0000
Message-ID: <124315.rc669203034@nixpkgs.nixlore.dev>
In-Reply-To: <124315.rc669170447@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.rc669170447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r669203034
X-GitHub-Login: jtojnar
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

The comments or removal would be nice for the cases where there is the discrepancy, like here, though.
