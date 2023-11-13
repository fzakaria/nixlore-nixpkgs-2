From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clevis: init & support for zfs, bcachefs and luks
Date: Mon, 13 Nov 2023 22:52:50 +0000
Message-ID: <257525.rc1391788204@nixpkgs.nixlore.dev>
In-Reply-To: <257525.rc1391672659@nixpkgs.nixlore.dev>
References: <257525@nixpkgs.nixlore.dev> <257525.rc1391672659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257525#discussion_r1391788204
X-GitHub-Login: ElvishJerricco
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

I mean it's a python script. You can put a temporary directory path or the value of the `NIX_BUILD_TOP` env variable into a python variable and use that in strings. It's not a good idea to use hardcoded paths in `/tmp` because the sandbox may not necessarily be enabled.
