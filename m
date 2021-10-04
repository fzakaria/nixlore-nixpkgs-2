From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add missing TPM2 build dependencies
Date: Mon, 04 Oct 2021 09:06:18 +0000
Message-ID: <139864.rc721175246@nixpkgs.nixlore.dev>
In-Reply-To: <139864.patch.e8fe1c9efeda@nixpkgs.nixlore.dev>
References: <139864@nixpkgs.nixlore.dev> <139864.patch.e8fe1c9efeda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139864#discussion_r721175246
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-cryptenroll.nix b/nixos/tests/systemd-cryptenroll.nix
> @@ -0,0 +1,43 @@
> [...]
> +    machine.succeed("systemd-cryptenroll --tpm2-device=list")
> +    machine.succeed("echo -n lukspass | cryptsetup luksFormat -q /dev/vdb -")
> +    machine.succeed("PASSWORD=lukspass systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/vdb")
> +    machine.fail("PASSWORD=wrongpass systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/vdb")
> +    machine.succeed("${pkgs.systemd}/lib/systemd/systemd-cryptsetup attach luks /dev/vdb - tpm2-device=auto")
> +    machine.succeed("test -e /dev/mapper/luks")
> +    machine.succeed("${pkgs.systemd}/lib/systemd/systemd-cryptsetup detach luks")
> +    machine.succeed("systemd-cryptenroll --wipe-slot=tpm2 /dev/vdb")

Can we add this (or another partition) to `/etc/crypttab`, and see if unlocking via that works? (similar to nixos/tests/systemd.nix, L146)
