From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add missing TPM2 build dependencies
Date: Thu, 07 Oct 2021 11:54:47 +0000
Message-ID: <139864.rc724107565@nixpkgs.nixlore.dev>
In-Reply-To: <139864.rc724069448@nixpkgs.nixlore.dev>
References: <139864@nixpkgs.nixlore.dev> <139864.rc724069448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139864#discussion_r724107565
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-cryptenroll.nix b/nixos/tests/systemd-cryptenroll.nix
> @@ -0,0 +1,50 @@
> [...]
> +    machine.succeed("test -e /dev/tpmrm0")
> +    machine.succeed("systemd-cryptenroll --tpm2-device=list")
> +    machine.succeed("echo -n lukspass | cryptsetup luksFormat -q /dev/vdb -")
> +    machine.succeed("PASSWORD=lukspass systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/vdb")
> +    machine.fail("PASSWORD=wrongpass systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/vdb")
> +    machine.succeed("${pkgs.systemd}/lib/systemd/systemd-cryptsetup attach luks /dev/vdb - tpm2-device=auto")
> +    machine.succeed("mkfs.ext4 /dev/mapper/luks")
> +    machine.succeed("echo 'luks /dev/vdb - tpm2-device=auto' >> /etc/crypttab")

Sorry, I wasn't clear - I just meant that the adding to crypttab line should probably be moved to its own block, that also contains the reboot statement - and the comment above "Add it to crypttab" should probably be called "Add to /etc/crypttab, so it'll be auto-unlocked on a reboot".  - plus a newline introduced before the comment.
