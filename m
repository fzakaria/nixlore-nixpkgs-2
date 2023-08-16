From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix some recent issues with the iso image
Date: Wed, 16 Aug 2023 02:45:52 +0000
Message-ID: <249218.rc1295324641@nixpkgs.nixlore.dev>
In-Reply-To: <249218.rc1295254439@nixpkgs.nixlore.dev>
References: <249218@nixpkgs.nixlore.dev> <249218.rc1295254439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249218#discussion_r1295324641
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -185,33 +188,25 @@ let
> [...]
> -    fi
> -    if [ "\$textmode" != "true" -a "\$with_fonts" == "true" ]; then
> -      # Use graphical term, it can be either with background image or a theme.
> -      # input is "console", while output is "gfxterm".
> -      # This enables "serial" input and output only when possible.
> -      # Otherwise the failure mode is to not even enable gfxterm.
> -      if test "\$with_serial" == "yes"; then
> -        terminal_output gfxterm serial

It's already depending on the UEFI console feature to get up to the point where one can use serial [on UEFI]. So to get serial working in grub, you already had to have the UEFI console going to that serial port. So by relying on the intrinsic UEFI console support, it already fulfills the requirement for serial.

Also it's what was the cause of at least one issue.

On legacy boot, GRUB is not involved at all.
