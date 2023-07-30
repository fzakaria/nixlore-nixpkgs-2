From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Sun, 30 Jul 2023 06:06:56 +0000
Message-ID: <218441.rc1278515527@nixpkgs.nixlore.dev>
In-Reply-To: <218441.rc1118089311@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.rc1118089311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1278515527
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

Done.
