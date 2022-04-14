From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/installer: add kexec-boot
Date: Thu, 14 Apr 2022 14:40:30 +0000
Message-ID: <161253.rc850515511@nixpkgs.nixlore.dev>
In-Reply-To: <161253.patch.6ceedff33160@nixpkgs.nixlore.dev>
References: <161253@nixpkgs.nixlore.dev> <161253.patch.6ceedff33160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161253#discussion_r850515511
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kexec.nix b/nixos/tests/kexec.nix
> @@ -1,22 +1,46 @@
> [...]
> +    # Check the machine with kexec-boot.nix profile boots up
> +    node2.wait_for_unit("multi-user.target")
> +    node2.shutdown()
> +
> +    # Kexec node1 to the toplevel of node2 via the kexec-boot script
> +    node1.succeed('touch /run/foo')
> +    node1.execute('${nodes.node2.config.system.build.kexecBoot}/kexec-boot', check_return=False)
> +    node1.succeed('! test -e /run/foo')

Maybe check the hostname or something else that identifies the `node2` config?
This will succeed erroneously if it just reboots.
