From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.system76, system76-acpi, system76-io: init at 1.0.x
Date: Sun, 06 Sep 2020 18:40:12 +0000
Message-ID: <96514.c687866135@nixpkgs.nixlore.dev>
In-Reply-To: <96514@nixpkgs.nixlore.dev>
References: <96514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96514#issuecomment-687866135
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > According to `nix-review` some older kernels don't built with this kernel module:
> > ```
> > ...
> > 
> > 4 packages failed to build:
> > linuxPackages_4_4.system76 linuxPackages_4_4.system76-acpi linuxPackages_4_9.system76 linuxPackages_4_9.system76-acpi
> > 
> > ...
> > ```
> > 
> > 
> > I would add something like to each affected package
> > ```
> > broken = versionOlder kernel.version "4.9" || stdenv.isAarch64;
> > ```
> > 
> > 
> > (assuming that this driver does not make sense on aarch64 anyway).
> 
> Good point. I've blacklisted them for versions below 4.14, since that's the lowest version in Nixpkgs that builds. After remembering to remove `allowBroken = true;` from my `~/.config/nixpkgs/config.nix`, nixpkgs-review is still trying to build these targets, although I can confirm that evaluating e.g. `linuxPackages_4_4.system76.meta.broken` in `nix repl` shows true. I'm not sure why I don't see "N packages marked as broken and skipped:" myself.
> 
> Is the aarch64 check necessary? I've only listed i686 and x86_64 as supported platforms.

This is a bug in nix-review that was fixed recently.
