From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bcachefs: EOL kernel, out of date, unstable.
Date: Wed, 05 May 2021 04:20:52 +0000
Message-ID: <121767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121767
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

This is a thread to raise discussion on how to proceed with maintenance with this package.

I've experienced several file system corruptions.

The kernel that this build pulls in is end of life, and there's no other option but to use it or hack on nixpkgs, since this package is not a patch to NixOS kernels.

[On disk format](https://www.patreon.com/posts/disk-format-for-49169499) has changed and requires the use of the [compat-branch](https://evilpiepirate.org/git/bcachefs-tools.git/log/?h=compat) tools to fsck and upgrade your disk format, this is only a major issue if you run bcachefs on root, as your system will fail to boot without first upgrading the disk format. compat-branch will need to be included as a transitional tool for a while (1-2 years?).

My proposal:

* Adapt to a patch on NixOS kernel, this way we can get the latest version of the kernel and not be stuck on x.x.0

* Remove hard dependency on specific kernel package, so users can select what kernel package they want to use.

* package both compat and master branches of bcachefs-tools.

* Use evilpiepirate git source because it's more up to date.

***

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: bcachefs-tools, linuxPackages_testing_bcachefs

current version: 5.9.0 kernel, 2020.11.20
desired version: flexible kernel, open to suggestions on maintaining

###### Notify maintainers

maintainers: @davidak @chiiruno

***

https://discourse.nixos.org/t/systemd-random-seed-service-constantly-fails/12137

@hyperfekt made this [script here](https://raw.githubusercontent.com/hyperfekt/nix-exp/master/config/bcachefs-support.nix) which we can probably adapt to be a more robust solution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121767
