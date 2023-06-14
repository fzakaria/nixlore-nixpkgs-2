From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Wed, 14 Jun 2023 11:55:42 +0000
Message-ID: <234615.rc1229481925@nixpkgs.nixlore.dev>
In-Reply-To: <234615.rc1227393178@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.rc1227393178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1229481925
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/gdm.nix b/nixos/modules/services/x11/display-managers/gdm.nix
> @@ -229,40 +229,15 @@ in
> [...]
> +        sleep-inactive-battery-type = "nothing";
> +        sleep-inactive-ac-timeout = lib.gvariant.mkInt32 0;
> +        sleep-inactive-battery-timeout = lib.gvariant.mkInt32 0;
>        };
> -    in pkgs.stdenv.mkDerivation {
> -      name = "dconf-gdm-profile";
> -      buildCommand = ''
> -        # Check that the GDM profile starts with what we expect.

Do you mean that I should add the profile content into passthru then check it in the module?
