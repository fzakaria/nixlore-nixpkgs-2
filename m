From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: XEmbed tray icons on MATE became broken
Date: Mon, 26 Dec 2022 05:32:03 +0000
Message-ID: <122053.c1364904872@nixpkgs.nixlore.dev>
In-Reply-To: <122053@nixpkgs.nixlore.dev>
References: <122053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122053#issuecomment-1364904872
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not stale. This is still an issue to me, from my bisect and testing https://github.com/NixOS/nixpkgs/pull/118479 is the reason. Actually what I tested is 824aac34283bf95f2cd12ff1b0ffdb2b042c16e0 and 9d90e2dda237e7c0f1a4d771a5652e0faa85d9bd, and the issue happens in the latter but not in the former commit. Yeah NixOS 21.05pre in year 2022 :-)

https://user-images.githubusercontent.com/20080233/209500260-55e43a3b-6c8e-4f12-85cb-036002ffdc94.png

Reproducing the issue in a VM is not that painful, probably because https://github.com/NixOS/nixpkgs/pull/118479 has a [Hydra jobset](https://hydra.nixos.org/jobset/nixpkgs/libGL-headers). But you still have to do something with the Nixpkgs checkout:

- You need to apply acf90e478d970767da3b42652e99598f6dc414bb.
- You need to disable `noto-fonts-emoji` in `nixos/modules/config/fonts/fonts.nix` or you need to disable `enableDefaultFonts` - a dependency fails, not really related to this issue.
- It is possible to avoid building webkitgtk - you need to remove `yelp` and also disable gvfs in `nixos/modules/services/x11/desktop-managers/mate.nix`, also you need to remove mostly all extraPackages (but you probably still need to keep mate-applets, mate-media and mate-terminal since you want to reproduce the issue).
