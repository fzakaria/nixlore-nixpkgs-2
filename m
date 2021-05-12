From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sway: Various improvements (package, module, and documentation)
Date: Wed, 12 May 2021 21:53:19 +0000
Message-ID: <121925.c840120402@nixpkgs.nixlore.dev>
In-Reply-To: <121925@nixpkgs.nixlore.dev>
References: <121925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121925#issuecomment-840120402
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ehmry thanks, that's good to know. I plan on dropping `rxvt-unicode` after the NixOS 21.05 branch-off as we shouldn't keep it around forever. `alacritty` should remain part of the default though as it's used by Sway's default configuration (which should work out of the box for new users). But we've intentionally used `extraPackages` for this so that it can be customized easily.

Anyway, if `alacritty` isn't build on Hydra for AArch64 that seems like something we should change. It already seems to be build at least for `nixpkgs-unstable` (https://hydra.nixos.org/job/nixpkgs/trunk/alacritty.aarch64-linux and `nixos-20.09`: https://hydra.nixos.org/job/nixos/release-20.09-aarch64/nixpkgs.alacritty.aarch64-linux) but I didn't find it in the `nixos:trunk-combined` jobset (`nixos-unstable`).
