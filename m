From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/system/boot/systemd: add Ultrablue remote attestation in initrd
Date: Mon, 20 Mar 2023 10:09:57 +0000
Message-ID: <222068.rc1141888660@nixpkgs.nixlore.dev>
In-Reply-To: <222068.rc1141578884@nixpkgs.nixlore.dev>
References: <222068@nixpkgs.nixlore.dev> <222068.rc1141578884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222068#discussion_r1141888660
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-initrd-luks-ultrablue.nix b/nixos/tests/systemd-initrd-luks-ultrablue.nix
> @@ -0,0 +1,55 @@
> [...]
> +    };
> +    boot.loader.systemd-boot.enable = true;
> +
> +    environment.systemPackages = with pkgs; [ cryptsetup ];
> +    boot.initrd.systemd = {
> +      enable = true;
> +      emergencyAccess = true;
> +      ultrablue.enable = true;

I want to ensure that Ultrablue being in the chain **does not prevent** normal booting with a key, i.e. breaking LUKS setups.
