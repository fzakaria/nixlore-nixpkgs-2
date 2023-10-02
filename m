From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 02 Oct 2023 17:24:03 +0000
Message-ID: <257525.rc1342961670@nixpkgs.nixlore.dev>
In-Reply-To: <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.patch.27493b4d49b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1342961670
X-GitHub-Login: ElvishJerricco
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

Does a tang server have to be running in initrd for this? You haven't added tang to initrd.
