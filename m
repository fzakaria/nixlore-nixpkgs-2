From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dwarfs: init at 0.6.1
Date: Thu, 04 Aug 2022 16:57:49 +0000
Message-ID: <181723.c1205525442@nixpkgs.nixlore.dev>
In-Reply-To: <181723@nixpkgs.nixlore.dev>
References: <181723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181723#issuecomment-1205525442
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I did some experiments and saw ratios of 3-3.5x (that is, compressed size * ratio = original size) for my machines with stores >10 gigs. I didn't try actually booting a machine from it though or otherwise using nix tooling on it, but it should be possible with overlayfs and some cleverness in the initrd I think.

The biggest disadvantage is that there's no way yet to incrementally build a dwarfs image, so you'd have to periodically re-compress the whole thing, including stuff you'd compressed previously, as you modified the store over time.
