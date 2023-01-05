From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Name initrd-secrets by system, not by initrd
Date: Thu, 05 Jan 2023 13:55:30 +0000
Message-ID: <209156.rc1062498944@nixpkgs.nixlore.dev>
In-Reply-To: <209156.rc1062493527@nixpkgs.nixlore.dev>
References: <209156@nixpkgs.nixlore.dev> <209156.rc1062493527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209156#discussion_r1062498944
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/initrd-secrets-changing.nix b/nixos/tests/initrd-secrets-changing.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    machine.wait_for_unit("multi-user.target")
> +    print(machine.succeed("cat /run/keys/test"))
> +    machine.succeed(
> +        "cmp ${secret1InStore} /secret-from-initramfs",
> +        "cmp ${secret1InStore} /run/keys/test",
> +    )
> +    machine.succeed("grub-reboot 1")

For this I copied the pattern from the nixos-installer tests:

https://github.com/NixOS/nixpkgs/blob/af0b453724a59bc8fa90fa1dfad30896cc3df529/nixos/tests/installer.nix#L243-L244

You're right that I predicting the correct boot string is harder. Doable, but I figured from looking at the `grub.cfg` and knowing how the `grub.cfg` is constructed that taking the second entry would be the more straightforward and reliable approach.
