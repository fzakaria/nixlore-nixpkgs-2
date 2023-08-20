From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Sun, 20 Aug 2023 22:20:18 +0000
Message-ID: <243242.c1685410998@nixpkgs.nixlore.dev>
In-Reply-To: <243242@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#issuecomment-1685410998
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also some majorly quirky nuance with respect to systemd stage 1 and the new hibernation situation. So far, we've simply not supported not setting `boot.resumeDevice` (a.k.a. `resume=`) when using hibernation and systemd stage 1. We could simply continue this practice. But if we want to support systemd's expected behavior around these new EFI variables, we need to use an EFI-enabled systemd build in stage 1, and we need to include the `efivarfs` kernel module in initrd.

This does create a minor snag though. We currently have `systemd-gpt-auto-generator` in the initrd, and once `efivarfs` is there and an EFI-enabled build is used, that generator will take over the rootfs unless you have `root=` on the cmdline or `rd.systemd.gpt_auto=false`. This is a self imposed snag though; we can just remove the generator, since we don't actually use it.

By eliminating that snag and enabling EFI in systemd stage 1, we can drop the requirement for `boot.resumeDevice` with systemd stage 1 as long as the user has EFI! Which, now that systemd mandates the same anyway, is true for scripted initrd as well, bringing them to parity.

I would like to have scripted initrd check those EFI variables and use the `resume=` parameter rather than the way it currently does everything, but we can save that for later.
