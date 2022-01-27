From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libshumate: unstable-2021-10-06 -> 1.0.0.alpha.1
Date: Thu, 27 Jan 2022 13:12:00 +0000
Message-ID: <145846.rc793590822@nixpkgs.nixlore.dev>
In-Reply-To: <145846.patch.ee68e7a2a9c8@nixpkgs.nixlore.dev>
References: <145846@nixpkgs.nixlore.dev> <145846.patch.ee68e7a2a9c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145846#discussion_r793590822
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libshumate/default.nix b/pkgs/development/libraries/libshumate/default.nix
> @@ -68,11 +68,14 @@ stdenv.mkDerivation rec {
>  
>    postFixup = ''
>      # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
> -    moveToOutput share/doc/libshumate-0.0 "$devdoc"
> +    moveToOutput share/doc/libshumate-${lib.versions.majorMinor version} "$devdoc"

ABI version is not coupled to package version:

https://gitlab.gnome.org/GNOME/libshumate/-/blob/6404253a6298e1271e564f9fd8e521a2fd30e0f5/meson.build#L27
