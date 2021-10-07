From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add missing TPM2 build dependencies
Date: Thu, 07 Oct 2021 13:19:23 +0000
Message-ID: <139864.rc724172176@nixpkgs.nixlore.dev>
In-Reply-To: <139864.rc724102954@nixpkgs.nixlore.dev>
References: <139864@nixpkgs.nixlore.dev> <139864.rc724102954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139864#discussion_r724172176
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-cryptenroll.nix b/nixos/tests/systemd-cryptenroll.nix
> @@ -0,0 +1,69 @@
> [...]
> +    machine.succeed("systemd-cryptenroll --tpm2-device=list")
> +
> +    # Create LUKS partition
> +    machine.succeed("echo -n lukspass | cryptsetup luksFormat -q /dev/vdb -")
> +    # Enroll new LUKS key and bind it to Secure Boot state
> +    machine.succeed("PASSWORD=lukspass systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/vdb")
> +    # PASSWORD variable is undocumented and systemd-cryptenroll lacks non-interactive password arg
> +    # Check if PASSWORD variable still works by providing wrong password and expecting failure

As written below, let's shuffle things around here, explain the use of PASSWORD (with link to the issue) the first time it's used, and for the fail part describe what we test.
