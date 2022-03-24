From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yuzu-{ea,mainline}: {2557,953} -> {2690,992}
Date: Thu, 24 Mar 2022 16:09:08 +0000
Message-ID: <165472.r920357858@nixpkgs.nixlore.dev>
In-Reply-To: <165472@nixpkgs.nixlore.dev>
References: <165472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165472#pullrequestreview-920357858
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very nice! Thanks for all your effort.

Just a few things I noticed:

SDL being used from nixpkgs makes things less cluttered and also improves compile times. However we should keep an eye on upstream bumping the SDL requirement at which point we have to also upgrade SDL or switch to the bundled SDL again. This isn’t a real problem right now, just a heads up for future updates.

The compatibility list is quite large and since it will probably be updated with every update, this will lead to huge changes over time. I don’t know if this causes any problems or is wanted in nixpkgs in general. Sadly, including this is the only option currently possible (and the compatibility list is quite nice, so it should be included). Maybe we should ask upstream if they are willing to provide snapshots of the compatibility list?

Replacing the icons is also something that should be done upstream if possible. There is [a list](https://github.com/yuzu-emu/yuzu/blob/master/dist/license.md) of non-free icons in the yuzu source code. Many of them were just borrowed from citra (see [their list](https://github.com/citra-emu/citra/blob/master/dist/license.md)), so this also affects citra (which currently only has `gpl2` set as its license). It [has been noted](https://github.com/citra-emu/citra/pull/5093#issuecomment-604676784) that this is a problem for distributions, though this has gone unnoticed.

While the update script works when used standalone, it does not work with the maintainer update script (like with `nix-shell maintainers/scripts/update.nix --argstr package yuzu-mainline`). Am I doing this wrong or is there something that the maintainer update script expects, that this update script does not implement?
