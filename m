From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Tue, 11 Apr 2023 19:08:26 +0000
Message-ID: <169116.c1503958180@nixpkgs.nixlore.dev>
In-Reply-To: <169116@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#issuecomment-1503958180
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pushing some final changes.

1. I've removed `boot.initrd.environment.etc`. It wasn't useful enough to justify, and it risked misleading people into thinking it would work for scripted stage 1.
2. I've added tests for systemd stage 1 to `nixos/tests/predictable-interface-names.nix`. This revealed the fact that `99-default.link` should be in systemd stage 1 regardless of whether networking is enabled, so it's been moved to the udev module.
3. I've added unit ordering details to `nixos-flush-networkd.service` for `initrd-switch-root.target` and `shutdown.target`.
4. I've uncommented `systemd-tmpfiles-setup.service`, as that *does* seem to work in the current state of this branch. I originally commented it out when I was trying to share the `sshd` module between stages 1 and 2, and there was an ordering problem with it and LUKS disks. That's no longer the case.
5. I've reworked the `systemd-initrd-networkd-ssh` test so that it tests unlocking a LUKS disk, rather than a random `systemd-ask-passphrase` query. This is how I verified that `systemd-tmpfiles-setup` wasn't creating the ordering problem that it had been creating before. It's also just a more typical use case.
6. I set users' home directories to `/var/empty` to address @mlyxshi's comment.

And with that, I don't think I have any more concerns with this. Although I *would* like to get an approving review from someone on @NixOS/systemd who knows a bit about systemd stage 1 and/or networkd first, if anyone wants to hit the merge button I wouldn't object.
