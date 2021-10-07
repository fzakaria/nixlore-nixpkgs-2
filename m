From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add missing TPM2 build dependencies
Date: Thu, 07 Oct 2021 10:47:28 +0000
Message-ID: <139864.rc724065485@nixpkgs.nixlore.dev>
In-Reply-To: <139864.patch.e8fe1c9efeda@nixpkgs.nixlore.dev>
References: <139864@nixpkgs.nixlore.dev> <139864.patch.e8fe1c9efeda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139864#discussion_r724065485
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-cryptenroll.nix b/nixos/tests/systemd-cryptenroll.nix
> @@ -0,0 +1,50 @@
> [...]
> +    def start_swtpm():
> +        subprocess.run(["mkdir", "-p", "${etpm}"])
> +        subprocess.Popen(["${pkgs.swtpm}/bin/swtpm", "socket", "--tpmstate", "dir=${etpm}", "--ctrl", "type=unixio,path=${etpm}/swtpm-sock", "--log", "level=0", "--tpm2"])
> +
> +    start_swtpm()
> +    machine.succeed("test -e /dev/tpm0")
> +    machine.succeed("test -e /dev/tpmrm0")
> +    machine.succeed("systemd-cryptenroll --tpm2-device=list")

Let's structure this a bit nicer with some newlines, each block with a descriptive comment in front.

I was first confused and assumed we start the tpm after the machine, but it's the first `machine.succeed` booting the machine up lazily.

Let's make this more explicit, and add a `machine.start()` statement after the `start_swtpm()` function.

And add a comment "Verifying the TPM device is available and systemd-cryptencroll can access it" in front
