From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Tue, 13 Jan 2026 15:00:38 +0000
Message-ID: <216245.rc2686808138@nixpkgs.nixlore.dev>
In-Reply-To: <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev> <216245.patch.7a3e9ef2a175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#discussion_r2686808138
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/howdy/package.nix b/pkgs/by-name/ho/howdy/package.nix
> @@ -72,14 +74,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # Don't install the config file. We handle it in the module.
> -    ./dont-install-config.patch
> -
> -    # Fix python path for howdy-gtk
> -    ./fix-gtk-py-path.patch
> +    # Allows specifying whether to install config file. Paired with the
> +    # `install_config` meson option. Needed to disallow installing the config
> +    # file, which is handled by the NixOS module.

Pretty good, but please write in the 3rd sentence: "disallow installing the config file in `/etc/howdy`, as it is not allowed by the Nix sandbox. A NixOS module creates `/etc/howdy` of course."
