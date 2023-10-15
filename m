From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Sun, 15 Oct 2023 17:41:34 +0000
Message-ID: <257525.rc1359918796@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1342961670@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1342961670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1359918796
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/clevis.nix b/nixos/modules/system/boot/clevis.nix
> @@ -0,0 +1,97 @@
> [...]
> +      }));
> +    };
> +
> +    boot.initrd.clevis.useTang = mkOption {
> +      description = "Wether the clevis secret used to decrypt the devices are binded to a Tang server";
> +      default = false;
> +      type = types.bool;
> +    };

So this option was just to trigger a warning to remind people that if they use a tang server they have to setup networking in initrd. The tang server is hosted on another machine. After consideration, I think I'll just remove it.
