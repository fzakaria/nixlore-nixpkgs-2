From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add documentation for the pkgs.portableService tool
Date: Fri, 07 Oct 2022 10:42:04 +0000
Message-ID: <193081.c1271426228@nixpkgs.nixlore.dev>
In-Reply-To: <193081@nixpkgs.nixlore.dev>
References: <193081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193081#issuecomment-1271426228
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No. you can not. Well you could write a derivation that copies out the unit from the derivation in theory. But the pattern of packages shipping their own units is very common in Nixpkgs. I'd say most stuff we ship in NixOS we use the upstream systemd unit instead of defining our own. It would be a pity if we can't support that. https://github.com/NixOS/nixpkgs/search?q=systemd.packages
> 
> > in portable images, the units need to be copied to either /etc/systemd/system or /usr/lib/systemd/system (I chose the first one) in order for portabled to find them (and extract them).
> 
> If it also looks in `/lib` next to `/usr/lib` it should work I think. If it doesn't then maybe we should do the same as we do in NixOS: discover all the paths in `$out/lib/systemd/systemd`for a package and symlink them to `/etc/systemd/system`:
> 
> https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/systemd-lib.nix#L169-L188
> 
> Might be nice future work. Not a blocker for merging this

@arianvp do you want to create a followup issue for this?
