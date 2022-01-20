From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebuilding NixOS on Raspberry Pi 4 fails after commit 4014fb6
Date: Thu, 20 Jan 2022 21:21:49 +0000
Message-ID: <155925.c1017938726@nixpkgs.nixlore.dev>
In-Reply-To: <155925@nixpkgs.nixlore.dev>
References: <155925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155925#issuecomment-1017938726
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that the new type causes multiple definitions to be merged (concatenated as strings), and since you're probably generating an SD image your config has `boot.loader.generic-extlinux-compatible.enable = true` which results in two definitions for `system.build.installBootLoader`, one from [`raspberrypi.nix`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/raspberrypi/raspberrypi.nix) and one from [`generic-extlinux-compatible`](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/generic-extlinux-compatible/default.nix) (notice the `-g` there in `builderArgs`), so the resulting builder is nonsense.

Now I wonder why this succeeded before this commit. EDIT: it's because `type.attrs` merges with `//`, and in this case the `extlinux` definition was winning.
