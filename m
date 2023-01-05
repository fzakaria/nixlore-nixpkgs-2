From: "JohannesEbke" <JohannesEbke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Name initrd-secrets by system, not by initrd
Date: Thu, 05 Jan 2023 13:50:09 +0000
Message-ID: <209156.rc1062493527@nixpkgs.nixlore.dev>
In-Reply-To: <209156.patch.678eed323ffd@nixpkgs.nixlore.dev>
References: <209156@nixpkgs.nixlore.dev> <209156.patch.678eed323ffd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209156#discussion_r1062493527
X-GitHub-Login: JohannesEbke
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

I had to read the test twice to spot that this reboots into the specialisation 2 (second entry in Grub, numbered from zero). 

According to the `grub-reboot` man page this could also be a menu item title - more readable, but probably unpredictable?

I think at least a comment would be nice, though!
