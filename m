From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add missing TPM2 build dependencies
Date: Thu, 07 Oct 2021 11:51:18 +0000
Message-ID: <139864.rc724105325@nixpkgs.nixlore.dev>
In-Reply-To: <139864.rc724066636@nixpkgs.nixlore.dev>
References: <139864@nixpkgs.nixlore.dev> <139864.rc724066636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139864#discussion_r724105325
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-cryptenroll.nix b/nixos/tests/systemd-cryptenroll.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +    start_swtpm()
> +    machine.succeed("test -e /dev/tpm0")
> +    machine.succeed("test -e /dev/tpmrm0")
> +    machine.succeed("systemd-cryptenroll --tpm2-device=list")
> +    machine.succeed("echo -n lukspass | cryptsetup luksFormat -q /dev/vdb -")
> +    machine.succeed("PASSWORD=lukspass systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/vdb")
> +    machine.fail("PASSWORD=wrongpass systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/vdb")

Does `systemd-cryptencroll` use the `systemd-ask-password(1)` framework? If so, we could use the `systemd-tty-ask-password-agent --query` mechanism to provide them…

If it doesn't, we should probably open an issue so that this `PASSWORD` env var is documented - I'm not really comfortable relying on something undocumented, that might be silently dropped.
