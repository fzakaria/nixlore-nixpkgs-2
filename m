From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/{networkd,dhcpcd}: remove udev-settle hack
Date: Thu, 18 Feb 2021 22:23:29 +0000
Message-ID: <107382.rc578786647@nixpkgs.nixlore.dev>
In-Reply-To: <107382.patch.8e59a682a5e9@nixpkgs.nixlore.dev>
References: <107382@nixpkgs.nixlore.dev> <107382.patch.8e59a682a5e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107382#discussion_r578786647
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -202,12 +202,22 @@ in
> [...]
>          example = ''
>            SUBSYSTEM=="net", ACTION=="add", DRIVERS=="?*", ATTR{address}=="00:1D:60:B9:6D:4F", KERNEL=="eth*", NAME="my_fast_network_card"
>          '';
>          type = types.lines;
> +        description = ''
> +          <command>udev</command> rules to include in the initrd. They'll
> +          be written into file <filename>99-local.rules</filename>. Thus
> +          they are read and applied after all other rules.

Are they also added to the udev rules on the real system?

What does "all other rules" here refer to?
