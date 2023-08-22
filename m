From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] systemd: 253.5 -> 254.3
Date: Tue, 22 Aug 2023 02:15:51 +0000
Message-ID: <243242.c1687311643@nixpkgs.nixlore.dev>
In-Reply-To: <243242@nixpkgs.nixlore.dev>
References: <243242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243242#issuecomment-1687311643
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So here are the things I see needing to still be done:
> 
> * We need to address the change in hibernation behavior from systemd. Now, if you don't use EFI, systemd will refuse to hibernate unless you have a `resume=` cmdline parameter. If you do use EFI, systemd will set some EFI variables, expecting them to be used for resume (unless `resume=` is present), which we don't respect. We could use these instead of the logic we use to auto-detect the hibernate image device.

I would love if you can push a commit for this one, I am afraid I don't have all the context you had on this one.

> * We need a solution to [permissions issues with openzfs systemd/systemd#28653](https://github.com/systemd/systemd/issues/28653). I know that issue is about ZFS specifically, so it seems like we could add a simple workaround, but it's actually a much broader problem, so we should fix it completely. We can either revert [systemd/systemd@b42482a](https://github.com/systemd/systemd/commit/b42482af904ae0b94a6e4501ec595448f0ba1c06), or we can backport their fix [Udev vs tmpfiles take 3 systemd/systemd#28784 (comment)]
(https://github.com/systemd/systemd/pull/28784#issuecomment-1685238230)

Implemented.

> * We have an issue with vconsole not working right with systemd stage 1. This is because the udev rules now start `systemd-vconsole-setup.service` instead of whatever they did before. Luckily all this means is that now we have to add that service to `boot.initrd.systemd.additionalUpstreamUnits` in `nixos/modules/config/console.nix`.

Implemented.

> * Finally, we still have the warning about globally readable `/boot` to address. I'm not entirely sure what to do here. Maybe change some permissions in `systemd-boot-builder.py`?

I guess we can fixup the permissions, but that won't work for, e.g. lanzaboote. Maybe this should be a user activation script for fixup, but heh.
