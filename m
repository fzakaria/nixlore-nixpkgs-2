From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gnomeExtensions: Some more cleanup
Date: Tue, 13 Jul 2021 23:19:36 +0000
Message-ID: <124315.rc669172013@nixpkgs.nixlore.dev>
In-Reply-To: <124315.patch.bffbf4617a1b@nixpkgs.nixlore.dev>
References: <124315@nixpkgs.nixlore.dev> <124315.patch.bffbf4617a1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124315#discussion_r669172013
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/unite/default.nix b/pkgs/desktops/gnome/extensions/unite/default.nix
> @@ -11,22 +11,25 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-Ys2kWPj/FugW/LkvLAZdbj7Ufg/KShC+EX6QrjKNVH8=";
>    };
>  
> -  uuid = "unite@hardpixel.eu";
> +  passthru = {
> +    extensionUuid = "unite@hardpixel.eu";
> +    extensionPortalSlug = "unit";

This should be `unite`. This is actually what causes the eval failure.
