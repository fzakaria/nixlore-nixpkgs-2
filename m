From: "iliana" <iliana@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GRUB install fails with aarch64-efi target
Date: Mon, 05 Jun 2023 04:05:52 +0000
Message-ID: <222491.c1576008432@nixpkgs.nixlore.dev>
In-Reply-To: <222491@nixpkgs.nixlore.dev>
References: <222491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222491#issuecomment-1576008432
X-GitHub-Login: iliana
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this (same culprit, different root cause) and debugged a little. This is because `$grubTarget` on aarch64-linux is `""`, as it is usually EFI-only.

If `boot.loader.grub.devices = ["nodev"]`, this conditional sets `$grub` to null:

https://github.com/NixOS/nixpkgs/blob/e7603eba51f2c7820c0a182c6bbb351181caa8e7/nixos/modules/system/boot/loader/grub/grub.nix#L18-L23

But if `devices` is set to any other value, `$grub` gets filled in with the path to a build that does not support EFI (not sure how that works). Thus this dies, because `$grub` and `$grubEfi` are both set, but `$grubTarget` is unset:

https://github.com/NixOS/nixpkgs/blob/945f0625d549db0fc3e4d05484223cca14698064/nixos/modules/system/boot/loader/grub/install-grub.pl#L582-L587

In the case of ne9z/dotfiles-flake (used by your Root on ZFS Guide), setting `devices` to `["nodev"]` on aarch64 should resolve the issue.

However if you are me, and are solely using `boot.loader.grub.mirroredBoots` (instead of `devices`), you are out of luck. I'm not sure what the correct fix here is, but I think the conditional in grub.nix I mention above should be looking at `mirroredBoots`, which gets generated based on `devices` if unset. I might work on a patch for that.
