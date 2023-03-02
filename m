From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] various: (re-)disable introspection if no emulator
Date: Thu, 02 Mar 2023 12:51:35 +0000
Message-ID: <219155.rc1123050235@nixpkgs.nixlore.dev>
In-Reply-To: <219155.patch.7c643c33121f@nixpkgs.nixlore.dev>
References: <219155@nixpkgs.nixlore.dev> <219155.patch.7c643c33121f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219155#discussion_r1123050235
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsettings-desktop-schemas/default.nix b/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
> @@ -35,6 +38,10 @@ stdenv.mkDerivation rec {
>      patchShebangs build-aux/meson/post-install.py
>    '';
>  
> +  mesonFlags = [

Please keep the declarative attributes before phases and hooks in GNOME packages as per https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
