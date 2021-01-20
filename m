From: "holymonson" <holymonson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impure nixos on other Linux distro
Date: Wed, 20 Jan 2021 08:23:12 +0000
Message-ID: <110105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110105
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using other Linux distro with nixpkgs, and want to switch to NixOS but not entirely. Compare current implements
- nixpkgs, can only manage userspace packages, not system level services like plasma.
- nixos, tyrannically controlling the whole OS and everything.
- nixos with `isContainer = true;`, boot at `stage-2`, leave bootloader and mount untouched, but still mess /etc e.g. `passwd`.

I'm thinking we may split out a `stage-3`, between container and nixpkgs, to control services only. It should
- leave hardware or filesystem related untouched.
- live alone with other distro same as nixpkgs
- only depends on host's systemd (and kernel)
- don't mess /etc unless we explicitly make config in `configuration.nix`

This could benefit in
- easier to switch to NixOS. Since new user to NixOS is usually an experienced Linux user who are already running their own Linux, it will take much time to deploy a new OS.
- take advantage of other distro, at least in my view, archlinux's AUR provides more convenience than nixpkgs for many standalone or precompiled packages.
- easier to deploy to SBS like raspberry pi because they may have specific well tuned system.

I have done some test but before pushing further, I want to ask maintainers' options or plans, in case it should be called off in advance.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110105
