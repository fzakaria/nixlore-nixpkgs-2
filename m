From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add missing TPM2 build dependencies
Date: Thu, 07 Oct 2021 10:48:17 +0000
Message-ID: <139864.rc724066001@nixpkgs.nixlore.dev>
In-Reply-To: <139864.patch.e8fe1c9efeda@nixpkgs.nixlore.dev>
References: <139864@nixpkgs.nixlore.dev> <139864.patch.e8fe1c9efeda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139864#discussion_r724066001
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-cryptenroll.nix b/nixos/tests/systemd-cryptenroll.nix
> @@ -0,0 +1,50 @@
> [...]
> +        subprocess.Popen(["${pkgs.swtpm}/bin/swtpm", "socket", "--tpmstate", "dir=${etpm}", "--ctrl", "type=unixio,path=${etpm}/swtpm-sock", "--log", "level=0", "--tpm2"])
> +
> +    start_swtpm()
> +    machine.succeed("test -e /dev/tpm0")
> +    machine.succeed("test -e /dev/tpmrm0")
> +    machine.succeed("systemd-cryptenroll --tpm2-device=list")
> +    machine.succeed("echo -n lukspass | cryptsetup luksFormat -q /dev/vdb -")
> +    machine.succeed("PASSWORD=lukspass systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/vdb")

This formats an empty block device and stores the key in pcrs 7, right? Please add a comment.
