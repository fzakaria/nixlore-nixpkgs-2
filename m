From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Tue, 22 Aug 2023 02:06:08 +0000
Message-ID: <243242.c1687305205@nixpkgs.nixlore.dev>
In-Reply-To: <243242@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#issuecomment-1687305205
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's also some majorly quirky nuance with respect to systemd stage 1 and the new hibernation situation. So far, we've simply not supported not setting `boot.resumeDevice` (a.k.a. `resume=`) when using hibernation and systemd stage 1. We could simply continue this practice. But if we want to support systemd's expected behavior around these new EFI variables, we need to use an EFI-enabled systemd build in stage 1, and we need to include the `efivarfs` kernel module in initrd.
> 
> This does create a minor snag though. We currently have `systemd-gpt-auto-generator` in the initrd, and once `efivarfs` is there and an EFI-enabled build is used, that generator will take over the rootfs unless you have `root=` on the cmdline or `rd.systemd.gpt_auto=false`. This is a self imposed snag though; we can just remove the generator, since we don't actually use it.
> 
> By eliminating that snag and enabling EFI in systemd stage 1, we can drop the requirement for `boot.resumeDevice` with systemd stage 1 as long as the user has EFI! Which, now that systemd mandates the same anyway, is true for scripted initrd as well, bringing them to parity.
> 
> I would like to have scripted initrd check those EFI variables and use the `resume=` parameter rather than the way it currently does everything, but we can save that for later.

I'm not sure if I understand well your proposal.

Can you clarify if you propose to:

(1) Use an EFI enabled build for systemd (which we do in this PR)
(2) Add `efivarfs` in initrd (which we don't)
(3) Set `rd.systemd_gpt_auto=false` always or not?
(4) Dropping `boot.resumeDevice` need?
(5) Changing scripted initrd to adhere to the new logic you propose at the end in another PR.

Am I right?
