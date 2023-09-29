From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add boot.initrd.unl0kr
Date: Fri, 29 Sep 2023 06:38:12 +0000
Message-ID: <218441.rc1340951398@nixpkgs.nixlore.dev>
In-Reply-To: <218441.rc1329424495@nixpkgs.nixlore.dev>
References: <218441@nixpkgs.nixlore.dev> <218441.rc1329424495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218441#discussion_r1340951398
X-GitHub-Login: tomfitzhenry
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

In general, users of unl0kr will have to make sure that they have the right modules for their hardware, and it's non-trivial to know which modules those are. nixos-hardware is a better place for this sort of config, so I've removed these entries entirely for now.

If we find some kernel modules are required across all hardware, we can add those kernel modules to this NixOS module then. It would be a breaking change to remove a module, but non-breaking to have to add one.
