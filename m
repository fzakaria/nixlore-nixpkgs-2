From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/luksroot: add tryEmptyPassphrase option
Date: Sat, 18 Feb 2023 01:16:23 +0000
Message-ID: <176828.rc1110472244@nixpkgs.nixlore.dev>
In-Reply-To: <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
References: <176828@nixpkgs.nixlore.dev> <176828.patch.cccc3f8a8e2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176828#discussion_r1110472244
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/initrd-luks-empty-passphrase.nix b/nixos/tests/initrd-luks-empty-passphrase.nix
> @@ -0,0 +1,97 @@
> [...]
> +
> +    def grub_select_boot_luks_missing_key_file():
> +        """
> +        Selects "boot-luks" from the GRUB menu
> +        to trigger a login request.
> +        """
> +        machine.send_monitor_command("sendkey down")
> +        machine.send_monitor_command("sendkey ret")

These `grub_select_boot_` functions can be deleted
