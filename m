From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Tue, 19 Sep 2023 00:45:28 +0000
Message-ID: <218441.rc1329424495@nixpkgs.nixlore.dev>
In-Reply-To: <218441.patch.69e24a579c9a@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.patch.69e24a579c9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1329424495
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/unl0kr.nix b/nixos/modules/system/boot/unl0kr.nix
> @@ -0,0 +1,93 @@
> [...]
> +        assertion = cfg.enable -> config.boot.initrd.systemd.enable;
> +        message = "boot.initrd.unl0kr is only supported with boot.initrd.systemd.";
> +      }
> +    ];
> +    boot.initrd.availableKernelModules = [
> +      "evdev" # for entering pw
> +      "bochs"
> +    ];

Are these hardware-specific?
