From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsettings-desktop-schemas: support cross-compilation
Date: Sun, 18 Jul 2021 00:08:59 +0000
Message-ID: <130489.rc671758877@nixpkgs.nixlore.dev>
In-Reply-To: <130489.patch.0f2eefd0bdd8@nixpkgs.nixlore.dev>
References: <130489@nixpkgs.nixlore.dev> <130489.patch.0f2eefd0bdd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130489#discussion_r671758877
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsettings-desktop-schemas/default.nix b/pkgs/development/libraries/gsettings-desktop-schemas/default.nix
> @@ -29,9 +29,14 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [
>      glib
> +  ] ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [
>      gobject-introspection

This should likely go to native build inputs
