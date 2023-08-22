From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Tue, 22 Aug 2023 05:18:17 +0000
Message-ID: <243242.c1687446207@nixpkgs.nixlore.dev>
In-Reply-To: <243242@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#issuecomment-1687446207
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * We need a solution to [permissions issues with openzfs systemd/systemd#28653](https://github.com/systemd/systemd/issues/28653). I know that issue is about ZFS specifically, so it seems like we could add a simple workaround, but it's actually a much broader problem, so we should fix it completely. We can either revert [systemd/systemd@b42482a](https://github.com/systemd/systemd/commit/b42482af904ae0b94a6e4501ec595448f0ba1c06), or we can backport their fix [Udev vs tmpfiles take 3 [Udev vs tmpfiles take 3 systemd/systemd#28784](https://github.com/systemd/systemd/pull/28784) (comment)]
> >   ([Udev vs tmpfiles take 3 systemd/systemd#28784 (comment)](https://github.com/systemd/systemd/pull/28784#issuecomment-1685238230))
> 
> Implemented.

I believe backporting their fix requires adding a new unit `systemd-tmpfiles-setup-dev-early.service` to the default upstream units.

> I'm not sure if I understand well your proposal.
> 
> Can you clarify if you propose to:
> 
> (1) Use an EFI enabled build for systemd (which we do in this PR)
> (2) Add `efivarfs` in initrd (which we don't)
> (3) Set `rd.systemd_gpt_auto=false` always or not?
> (4) Dropping `boot.resumeDevice` need?
> (5) Changing scripted initrd to adhere to the new logic you propose at the end in another PR.
> 
> Am I right?

1. We do not currently use an EFI enabled build for systemd *in stage 1*.
2. Right
3. No, I think it would work to get rid of `systemd-gpt-auto-generator` instead, because we don't use that and actually actively don't want it doing anything anyway.
4. Sort of. We would be *adding* that as a requirement for non-EFI systems, because that's now required by systemd. But with the previous points, we can *remove it* as a requirement _for systemd stage 1_ on EFI systems.
5. Yea, I think that would be another PR.
