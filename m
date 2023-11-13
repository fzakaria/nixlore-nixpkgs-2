From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 13 Nov 2023 22:56:27 +0000
Message-ID: <257525.rc1391790746@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1391672659@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1391672659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1391790746
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -110,8 +126,45 @@ let
> [...]
> +            """Check whether the swtpm process exited due to an error"""
> +            def check(self):
> +                exit_code = self.proc.poll()
> +                if exit_code is not None and exit_code != 0:
> +                    raise Exception("swtpm process died")
> +
> +
> +      os.mkdir("/tmp/swtpm")

In the python script yes, but the same directory has to be provided here: https://github.com/NixOS/nixpkgs/blob/e422cd241f31b38c5613579388a0ec3b1a64c276/nixos/tests/installer.nix#L482
