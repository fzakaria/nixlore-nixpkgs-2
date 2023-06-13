From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dconf: support generating from attrs
Date: Tue, 13 Jun 2023 00:56:58 +0000
Message-ID: <234615.rc1227393178@nixpkgs.nixlore.dev>
In-Reply-To: <234615.patch.0e6827ed9c09@nixpkgs.nixlore.dev>
References: <234615@nixpkgs.nixlore.dev> <234615.patch.0e6827ed9c09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234615#discussion_r1227393178
X-GitHub-Login: jtojnar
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

And we should probably keep the check so that it does not get desynchronized. Maybe take a look at [`fwupd`’s `passthru`s](https://github.com/NixOS/nixpkgs/blob/fc5724e33a4a51c3d6c80959360714a227e03d72/pkgs/os-specific/linux/firmware/fwupd/default.nix#L337-L401) for inspiration.
