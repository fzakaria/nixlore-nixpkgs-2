From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing: 5.13-rc6 -> 5.14-rc3
Date: Mon, 26 Jul 2021 07:12:59 +0000
Message-ID: <131552.rc676346229@nixpkgs.nixlore.dev>
In-Reply-To: <131552@nixpkgs.nixlore.dev>
References: <131552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131552#discussion_r676346229
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kernel-generic.nix b/nixos/tests/kernel-generic.nix
> @@ -6,23 +6,25 @@
> [...]
> +        };
> +
> +      testScript =
> +        ''
> +          assert "Linux" in machine.succeed("uname -s")
> +          assert "${linuxPackages.kernel.modDirVersion}" in machine.succeed("uname -a")
> +        '';
> +    })

If you think that thsi formatting is really needed, please do it in a separate commit.
