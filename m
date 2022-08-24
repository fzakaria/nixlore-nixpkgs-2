From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_plymouth:_unstable-2021-10-18_=E2=86=92_22.02.1?= =?utf-8?q?22?=
Date: Wed, 24 Aug 2022 12:30:49 +0000
Message-ID: <183024.c1225658140@nixpkgs.nixlore.dev>
In-Reply-To: <183024@nixpkgs.nixlore.dev>
References: <183024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183024#issuecomment-1225658140
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to nixos-unstable, rebuilt my laptop with `boot.plymouth.enable` enabled, tested reboot cycle with lightdm enabled and then gdm enabled, seem to work.

Looks like [`share/plymouth/themes/spinfinity/header-image.png`](https://github.com/NixOS/nixpkgs/blob/a52f0b86391f12fa3c919662e21bbab6e04f168e/pkgs/os-specific/linux/plymouth/default.nix#L92) is now expected to be a symlink to `/etc/plymouth/logo.png` because of [spinfinity: use logo file passed to configure](https://gitlab.freedesktop.org/plymouth/plymouth/-/commit/729869f5c0cf1cfbc34c92456f70c649a6420daf), maybe we can address that in postInstall (at least in the comment there) :thinking:
