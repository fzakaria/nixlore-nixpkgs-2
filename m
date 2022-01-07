From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosImages: add to pkgs
Date: Fri, 07 Jan 2022 09:44:28 +0000
Message-ID: <153551.rc780138934@nixpkgs.nixlore.dev>
In-Reply-To: <153551.patch.fa5098784527@nixpkgs.nixlore.dev>
References: <153551@nixpkgs.nixlore.dev> <153551.patch.fa5098784527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153551#discussion_r780138934
X-GitHub-Login: roberth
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

These underscores are counter to Nixpkgs conventions.

Does it make sense to use `.` here? If we use the same config to generate multiple images, it'd make sense to have `minimal.iso` for example. Otherwise, `isoMinimal` is fine.
