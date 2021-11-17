From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zram: modprobe: ERROR: could not insert 'zram': Invalid argument
Date: Wed, 17 Nov 2021 15:47:26 +0000
Message-ID: <146383.c971708266@nixpkgs.nixlore.dev>
In-Reply-To: <146383@nixpkgs.nixlore.dev>
References: <146383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146383#issuecomment-971708266
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i assume a reboot fixed this? its probably because the booted kernel and the updated kernel versions mismatched

i suspect that this line may be causing it https://github.com/NixOS/nixpkgs/blob/34fdd877ea9cca8bc21edf557ae2ed7690a29bf3/pkgs/os-specific/linux/kmod/default.nix#L7

it was added in this pr https://github.com/NixOS/nixpkgs/pull/17738 but it states that
> We first want to check /run/current-system/kernel-modules and, if there are no modules for our kernel version there, fall back to /run/booted-system/kernel-modules. This way we both allow to enable new kernel packages without a reboot and make the system run consistently after a kernel update before new kernel was loaded.

extra info at https://lore.kernel.org/linux-modules/20160816005032.28881-1-ab@fmap.me/
