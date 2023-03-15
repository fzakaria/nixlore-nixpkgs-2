From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: fix allow_reboot
Date: Wed, 15 Mar 2023 08:53:10 +0000
Message-ID: <221251.rc1136718874@nixpkgs.nixlore.dev>
In-Reply-To: <221251.rc1136710853@nixpkgs.nixlore.dev>
References: <221251@nixpkgs.nixlore.dev> <221251.rc1136710853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221251#discussion_r1136718874
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -154,13 +154,12 @@ def cmd(
> [...]
> -            else " -no-reboot"
>              " -device virtio-serial"
>              " -device virtconsole,chardev=shell"
>              " -device virtio-rng-pci"
>              " -serial stdio"
> +            if allow_reboot
> +            else " -no-reboot"
>          )

But also, i do not understand why *all* these flags shall be removed in the no-reboot case...
