From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] initrd: Opt-in bare bones systemd-based initrd
Date: Mon, 21 Mar 2022 14:41:00 +0000
Message-ID: <164943.rc831184901@nixpkgs.nixlore.dev>
In-Reply-To: <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
References: <164943@nixpkgs.nixlore.dev> <164943.patch.7ebb4ebe404a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164943#discussion_r831184901
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -0,0 +1,366 @@
> [...]
> +      '';
> +    };
> +    suppressedUnits = mkOption {
> +      default = [ ];
> +      type = types.listOf types.str;
> +      example = [ "systemd-backlight@.service" ];
> +      description = ''
> +        A list of units to suppress when generating system systemd configuration directory. This has

What does "suppress a unit" mean in this context? I find that unclear unless I look at the implementation
