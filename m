From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: add missing TPM2 build dependencies
Date: Thu, 07 Oct 2021 11:53:36 +0000
Message-ID: <139864.rc724106779@nixpkgs.nixlore.dev>
In-Reply-To: <139864.rc724065485@nixpkgs.nixlore.dev>
References: <139864@nixpkgs.nixlore.dev> <139864.rc724065485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139864#discussion_r724106779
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

Hm, with "blocks" I meant a newline after each logical sequence of commands. But yeah, it's probably mostly fine the way it is now (except for the reboot part further down).
