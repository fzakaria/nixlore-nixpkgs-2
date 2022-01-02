From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix builds broken by libportal update
Date: Sun, 02 Jan 2022 19:12:21 +0000
Message-ID: <153225.rc777244570@nixpkgs.nixlore.dev>
In-Reply-To: <153225.rc777244110@nixpkgs.nixlore.dev>
References: <153225@nixpkgs.nixlore.dev> <153225.rc777244110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153225#discussion_r777244570
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/nautilus/default.nix b/pkgs/desktops/gnome/core/nautilus/default.nix
> @@ -52,6 +53,17 @@ stdenv.mkDerivation rec {
> [...]
> +    # Fix build with latest libportal
> +    # https://gitlab.gnome.org/GNOME/nautilus/-/merge_requests/749
> +    (fetchpatch {
> +      url = "https://gitlab.gnome.org/GNOME/nautilus/-/commit/55cfd66ccca391fc144f5863ff6bfc1f3b137e2d.patch";
> +      sha256 = "xSb9l7xxEYpAwmdmeWT/t7Z9Ck3DPtsODzbReQW/Q70=";
> +      excludes = [
> +        "build-aux/flatpak/org.gnome.Nautilus.json"
> +        "build-aux/flatpak/org.gnome.Nautilus.yml"

Due to merge conflicts and irrelevancy (the Flatpak manifest is only used for building Flatpak package).
