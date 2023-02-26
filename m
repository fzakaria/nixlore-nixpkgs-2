From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Sun, 26 Feb 2023 13:48:26 +0000
Message-ID: <218441.rc1118089311@nixpkgs.nixlore.dev>
In-Reply-To: <218441.patch.69e24a579c9a@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.patch.69e24a579c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1118089311
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -0,0 +1,100 @@
> [...]
> +            "shutdown.target"
> +          ];
> +          script = ''
> +            ${pkgs.systemd}/bin/udevadm trigger
> +            ${pkgs.systemd}/bin/udevadm settle
> +            echo gogogo unl0kr > /dev/kmsg
> +            ${pkgs.tree}/bin/tree /dev/input/ > /dev/kmsg
> +            ${pkgs.libinput}/bin/libinput list-devices > /dev/kmsg

TODO: Remove. These have been left in for debugging during this PR.
