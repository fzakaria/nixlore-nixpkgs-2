From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Fix some recent issues with the iso image
Date: Mon, 14 Aug 2023 23:58:43 +0000
Message-ID: <249218.rc1294070224@nixpkgs.nixlore.dev>
In-Reply-To: <249218.patch.2de1bd778ccc@nixpkgs.nixlore.dev>
References: <249218@nixpkgs.nixlore.dev> <249218.patch.2de1bd778ccc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249218#discussion_r1294070224
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/cd-dvd/iso-image.nix b/nixos/modules/installer/cd-dvd/iso-image.nix
> @@ -24,6 +24,9 @@ let
>          # Name appended to menuentry defaults to params if no specific name given.
>          option.name or (optionalString (option ? params) "(${option.params})")
>          }' ${optionalString (option ? class) " --class ${option.class}"} {
> +          # Fallback to UEFI console for boot, efifb sometimes has difficulties.
> +          terminal_output console

For context, the stage-1 and up until the modesetting drived kicked in, the output was severely glitched out on the Steam Deck.

Anyway there are *literally no reasons* not to do that, as at that point we're already pivoting into the Linux kernel.
