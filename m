From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] retroarch: 1.11.0 -> 1.12.0
Date: Tue, 18 Oct 2022 16:59:31 +0000
Message-ID: <196623.rc998493332@nixpkgs.nixlore.dev>
In-Reply-To: <196623.patch.8dc48de2752b@nixpkgs.nixlore.dev>
References: <196623@nixpkgs.nixlore.dev> <196623.patch.8dc48de2752b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196623#discussion_r998493332
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/default.nix b/pkgs/applications/emulators/retroarch/default.nix
> @@ -54,57 +57,71 @@ stdenv.mkDerivation rec {
> [...]
> +    udev
> +  ];
>  
>    enableParallelBuilding = true;
>  
> -  configureFlags = lib.optionals stdenv.isLinux [ "--enable-kms" "--enable-egl" "--enable-dbus" ];
> +  configureFlags = [
> +    "--disable-update_cores"

This option substitutes the removed `disable-menu_show_core_updater.patch`.
