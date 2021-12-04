From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: fix ddterm
Date: Sat, 04 Dec 2021 18:19:09 +0000
Message-ID: <148591.rc762452016@nixpkgs.nixlore.dev>
In-Reply-To: <148591.patch.96e01b7e1689@nixpkgs.nixlore.dev>
References: <148591@nixpkgs.nixlore.dev> <148591.patch.96e01b7e1689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148591#discussion_r762452016
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
> @@ -57,4 +61,21 @@ super: lib.trivial.pipe super [
> [...]
>      '';
>    }))
> +
> +  (patchExtension "ddterm@amezin.github.com" (old: {
> +    # Requires gjs, zenity & vte via the typelib
> +    nativeBuildInputs = old.nativeBuildInputs or [] ++ [
> +      wrapGAppsHook
> +      gobject-introspection vte

`vte` should go to `buildInputs` since it is a host dependency.
