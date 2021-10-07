From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add missing TPM2 build dependencies
Date: Thu, 07 Oct 2021 10:53:04 +0000
Message-ID: <139864.rc724069052@nixpkgs.nixlore.dev>
In-Reply-To: <139864.patch.e8fe1c9efeda@nixpkgs.nixlore.dev>
References: <139864@nixpkgs.nixlore.dev> <139864.patch.e8fe1c9efeda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139864#discussion_r724069052
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-cryptenroll.nix b/nixos/tests/systemd-cryptenroll.nix
> @@ -0,0 +1,50 @@
> [...]
> +    machine.succeed("echo 'luks /dev/vdb - tpm2-device=auto' >> /etc/crypttab")
> +    machine.shutdown()
> +    # previously started swtpm instance exited with VM shutdown
> +    start_swtpm()
> +    machine.wait_for_unit("systemd-cryptsetup@luks.service")
> +    machine.succeed("mkdir -p /tmp/luks")
> +    machine.succeed("mount /dev/mapper/luks /tmp/luks")
> +    machine.succeed("systemd-cryptenroll --wipe-slot=tpm2 /dev/vdb")

Is there a reason we wipe here? To test wiping, or is there some leftover state outside the vm test? (`swtpm` persisting its state in the home dir of the host…)
