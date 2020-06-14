From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] EFI improvements for qemu-vm.nix
Date: Sun, 14 Jun 2020 09:22:26 +0000
Message-ID: <90280.rc439809353@nixpkgs.nixlore.dev>
In-Reply-To: <90280.patch.b278a7d75ae9@nixpkgs.nixlore.dev>
References: <90280@nixpkgs.nixlore.dev> <90280.patch.b278a7d75ae9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90280#discussion_r439809353
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
> @@ -6,26 +6,55 @@
> [...]
> -    machine.wait_for_unit("multi-user.target")
> +      machine.succeed("test -e /boot/loader/entries/nixos-generation-1.conf")
>  
> -    machine.succeed("test -e /boot/loader/entries/nixos-generation-1.conf")
> +      # Ensure we actually booted using systemd-boot
> +      # Magic number is the vendor UUID used by systemd-boot.
> +      machine.succeed(
> +          "test -e /sys/firmware/efi/efivars/LoaderEntrySelected-4a67b082-0a4c-41cf-b6c7-440b29bb8c4f"

Should this not also be done on the fallback test?
