From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosImages: add to pkgs
Date: Sat, 08 Jan 2022 01:00:11 +0000
Message-ID: <153551.rc780604692@nixpkgs.nixlore.dev>
In-Reply-To: <153551.rc780138934@nixpkgs.nixlore.dev>
References: <153551@nixpkgs.nixlore.dev> <153551.rc780138934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153551#discussion_r780604692
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -111,6 +111,16 @@ with pkgs;
> [...]
> +
> +  nixosImages = let
> +    system = stdenv.hostPlatform.system;
> +    release-packages = (import ../../nixos/release.nix) {
> +      supportedSystems = [ stdenv.hostPlatform.system ];
> +    };
> +  in lib.mapAttrs (name: value: value.${system})
> +    { inherit (release-packages) iso_minimal iso_gnome iso_plasma5 amazonImage; };

I think something like `isos.minimal` would be better. But that should be done in another PR. This is trying to tackle, how to test images from packages.
