From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Fixes from prefixed pkg config
Date: Thu, 25 Jun 2020 03:01:42 +0000
Message-ID: <91457.rc445281019@nixpkgs.nixlore.dev>
In-Reply-To: <91457@nixpkgs.nixlore.dev>
References: <91457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91457#discussion_r445281019
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsettings-desktop-schemas/default.nix b/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
> @@ -35,6 +35,9 @@ stdenv.mkDerivation rec {
>    postPatch = ''
>      chmod +x build-aux/meson/post-install.py
>      patchShebangs build-aux/meson/post-install.py
> +
> +    substituteInPlace meson.build \
> +      --replace "join_paths(datadir, 'pkgconfig')," "join_paths(libdir, 'pkgconfig'),"

This does not sound right. `pkg-config` should find them in datadir too: https://dev.gentoo.org/~mgorny/pkg-config-spec.html#package-search

Here it is in the setup hook: https://github.com/NixOS/nixpkgs/blob/8531aee99f4907bd255545eb94468e52a79a44f1/pkgs/build-support/pkg-config-wrapper/setup-hook.sh#L17
