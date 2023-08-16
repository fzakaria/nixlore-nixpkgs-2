From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix some recent issues with the iso image
Date: Wed, 16 Aug 2023 02:46:31 +0000
Message-ID: <249218.rc1295324933@nixpkgs.nixlore.dev>
In-Reply-To: <249218.rc1295255540@nixpkgs.nixlore.dev>
References: <249218@nixpkgs.nixlore.dev> <249218.rc1295255540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249218#discussion_r1295324933
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -658,13 +691,17 @@ in
> [...]
>        default = false;
>        type = types.bool;
>        example = true;
>        description = lib.mdDoc ''
> -        Whether to use textmode or graphical grub.
> -        false means we use textmode grub.
> +        Whether to use text mode or graphical grub.
> +        A value of `false` means graphical mode is not tried to be used.

Right, that was from the initial rewrite where I kept the `graphicalGrub` option name; good catch.
