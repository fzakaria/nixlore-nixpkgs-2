From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add missing TPM2 build dependencies
Date: Thu, 07 Oct 2021 13:30:42 +0000
Message-ID: <139864.rc724182474@nixpkgs.nixlore.dev>
In-Reply-To: <139864.rc724069052@nixpkgs.nixlore.dev>
References: <139864@nixpkgs.nixlore.dev> <139864.rc724069052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139864#discussion_r724182474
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

You'd need to wrap the test execution into a context:

```python
import subprocess
import tempfile

def start_swtpm(tpmstate):
    subprocess.Popen(["${pkgs.swtpm}/bin/swtpm", "socket", "--tpmstate", "dir="+tpmstate, "--ctrl", "type=unixio,path=${etpm}/swtpm-sock", "--log", "level=0", "--tpm2"])

with tempfile.TemporaryDirectory() as tpmstate:
    start_swtpm(tpmstate)
    machine.start()
    …
```

The folder is created automatically, and wiped when it's exited.
