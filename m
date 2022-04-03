From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.eog: Hardcode library path in gir
Date: Sun, 03 Apr 2022 17:27:42 +0000
Message-ID: <167056.rc841253511@nixpkgs.nixlore.dev>
In-Reply-To: <167056.patch.436855a9e669@nixpkgs.nixlore.dev>
References: <167056@nixpkgs.nixlore.dev> <167056.patch.436855a9e669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167056#discussion_r841253511
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/eog/default.nix b/pkgs/desktops/gnome/core/eog/default.nix
> @@ -38,6 +38,13 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-+zW/tRZ6QhIfWae5t6wNdbvQUXua/W2Rgx6E01c13fg=";
>    };
>  
> +  patches = [
> +    # Fix path to libeog.so in the gir file.
> +    # We patch gobject-introspection to hardcode absolute paths but
> +    # our Meson patch will only pass the info when install_dir is absolute as well.

Ideally, we would change the Meson patch to always pass `--fallback-library-path` but that would require us giving it much more thought.
