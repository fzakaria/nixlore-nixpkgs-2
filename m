From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.kexec: better test if we are in a new system
Date: Sat, 16 Apr 2022 18:12:09 +0000
Message-ID: <168945.rc851656578@nixpkgs.nixlore.dev>
In-Reply-To: <168945.rc851651987@nixpkgs.nixlore.dev>
References: <168945@nixpkgs.nixlore.dev> <168945.rc851651987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168945#discussion_r851656578
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kexec.nix b/nixos/tests/kexec.nix
> @@ -18,28 +16,32 @@ import ./make-test-python.nix ({ pkgs, lib, ... }: {
> [...]
>      node1.succeed('kexec --load /run/current-system/kernel --initrd /run/current-system/initrd --command-line "$(</proc/cmdline)"')
>      node1.execute("systemctl kexec >&2 &", check_return=False)
>      node1.connected = False
>      node1.connect()
>      node1.wait_for_unit("multi-user.target")
> 
> -    # Check the machine with kexec-boot.nix profile boots up
> +    # Check if the machine with kexec-boot.nix profile boots up

I imagined a situation where a kexec config would be mutually exclusive with other boot loading configs in the same NixOS configuration. It's what might make `node2` non-bootable, but perhaps we don't have to spell that out.
