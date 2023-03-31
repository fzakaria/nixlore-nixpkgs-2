From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/grub: Fixes to allow flicker-free boot, themes and bug fixes
Date: Fri, 31 Mar 2023 21:58:35 +0000
Message-ID: <220263.rc1154940688@nixpkgs.nixlore.dev>
In-Reply-To: <220263.rc1150505450@nixpkgs.nixlore.dev>
References: <220263@nixpkgs.nixlore.dev> <220263.rc1150505450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220263#discussion_r1154940688
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/grub.nix b/nixos/modules/system/boot/loader/grub/grub.nix
> @@ -450,6 +451,26 @@ in
> [...]
>  
> +      timeoutStyle = mkOption {
> +        default = "menu";
> +        type = types.enum [ "menu" "countdown" "hidden" ];
> +        description = lib.mdDoc ''
> +           - `menu` shows the menu.
> +           - `countdown` uses a text-mode countdown.
> +           - `hidden` hides GRUB entirely.

(Note to self) Link to the upstream docs about the hidden mode, in addition to stating which keys can be used to show the menu.
