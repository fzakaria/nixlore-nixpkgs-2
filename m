From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/grub: generate BLS entries
Date: Fri, 28 Feb 2025 17:38:05 +0000
Message-ID: <95901.c2691206119@nixpkgs.nixlore.dev>
In-Reply-To: <95901@nixpkgs.nixlore.dev>
References: <95901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95901#issuecomment-2691206119
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should either be reverted or fixed quickly, [before it gets into release channels](https://nixpk.gs/pr-tracker.html?pr=95901), ***as it can lead to breakage on user's systems***.

Test available here, please cherry-pick into the fixing PR:

 - https://github.com/samueldr/nixpkgs/commit/0b9edfe2d7eb5ba9cd65211435d22c8c979063be

* * *

This new behaviour is breaking assumptions under the BLS:

> # The Boot Loader Specification
>
> This document defines a set of file formats and naming conventions that
> allow the boot loader menu entries to be shared **between multiple
> operating systems** and boot loaders installed on one device.

(Emphasis my own.)

The changes here are currently breaking multi-boot setups where a BLS-aware bootloader is handling some boot options, and a NixOS is booted with GRUB.

Note that this also differs in behaviour compared to:

 - [nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py](https://github.com/NixOS/nixpkgs/blob/5954d3359cc7178623da6c7fd23dc7f7504d7187/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix)

Not re-using the same generator for all BLS entries generation has led to accidentally having diverging implementations.

***Additionally***, this behaviour should be behind an option, so it can be disabled. It probably should be a default-false option, too. The added BLS entries will be shown in the BLS entries menu, which may not be desirable when specifically configuring NixOS for GRUB usage.
