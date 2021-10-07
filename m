From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add missing TPM2 build dependencies
Date: Thu, 07 Oct 2021 12:33:40 +0000
Message-ID: <139864.rc724135055@nixpkgs.nixlore.dev>
In-Reply-To: <139864.rc724069052@nixpkgs.nixlore.dev>
References: <139864@nixpkgs.nixlore.dev> <139864.rc724069052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139864#discussion_r724135055
X-GitHub-Login: ymatsiuk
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

> swtpm has a `--tpmstate dir=<dir>` parameter:
>
> ```
> --tpmstate dir=<dir>[,mode=0...]
>                  : set the directory where the TPM's state will be written
>                    into; the TPM_PATH environment variable can be used
>                    instead;
>                    mode allows a user to set the file mode bits of the state files;
>                    the default mode is 0640;
> ```
[this](https://github.com/NixOS/nixpkgs/pull/139864/files#diff-f2af8273e464c0636509a5822c06a8bc461b42ea0ef8ed210ed3228e5193e6daR30) one right.
>
> It's probably best to wrap the test in a python `tempfile.TemporaryDirectory` contextmanager, to ensure there's no state accumulating when people run the test without running `swtpm` inside a nix derviation (when run via `nix-build nixos/tests/systemd-cryptenroll.nix`)

as you can tell I'm not a python developer, but I'll check this out. Without `swtpm` this test will fail, at least I expect it to because tpm is part of the VM config [here](https://github.com/NixOS/nixpkgs/pull/139864/files#diff-f2af8273e464c0636509a5822c06a8bc461b42ea0ef8ed210ed3228e5193e6daR15).
