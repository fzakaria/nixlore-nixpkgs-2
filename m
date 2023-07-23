From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Sun, 23 Jul 2023 11:50:22 +0000
Message-ID: <244907.rc1271433329@nixpkgs.nixlore.dev>
In-Reply-To: <244907.rc1271341194@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.rc1271341194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1271433329
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/bootloaders.nix b/nixos/modules/system/boot/loader/bootloaders.nix
> @@ -0,0 +1,66 @@
> [...]
> +      '';
> +    };
> +    boot.loader.enabled = mkOption {
> +      type = types.enum [
> +        "systemd-boot"
> +        "grub"
> +        "generic-extlinux-compatible"
> +      ];

This would definitely support multiple bootloaders, we went for plain subtrees as you can see in the latest, I'm not sure we need to use type merging at all in fact, what do you think of the latest?

> I wouldn't be sure of that. You can have some dependencies on config in your types and descriptions etc, unless they depend on things that aren't available during doc evaluation, such as pkgs in NixOS iirc. You do have to be careful not to include default values in a way that suggests they're unchangeable, but that's not a problem here I think.

Oh, interesting. In this situation, we let the "subtree" express the availabilities of "loader types".

> Is the point to pick a single bootloader?

We want to offer any combination of multiple bootloaders.
