From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.kexec: better test if we are in a new system
Date: Sat, 16 Apr 2022 17:21:03 +0000
Message-ID: <168945.rc851651987@nixpkgs.nixlore.dev>
In-Reply-To: <168945.patch.78a6caa5f808@nixpkgs.nixlore.dev>
References: <168945@nixpkgs.nixlore.dev> <168945.patch.78a6caa5f808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168945#discussion_r851651987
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

```suggestion
    # Check if the machine with kexec-boot.nix profile boots up - that it complements the regular boot config, rather than replacing it
```
