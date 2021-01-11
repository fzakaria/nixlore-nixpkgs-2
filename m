From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packages are still built against zfsStable when boot.zfs.enableUnstable
Date: Mon, 11 Jan 2021 18:17:11 +0000
Message-ID: <109031.c758132284@nixpkgs.nixlore.dev>
In-Reply-To: <109031@nixpkgs.nixlore.dev>
References: <109031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109031#issuecomment-758132284
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's *that* critical. I imagine most programs that have ZFS in their buildinputs only use features that have been stable in ZFS for ages and I'd expect ZFS itself to have sanity checks for at least the current two stable releases.

The worst thing that could happen would probably be the program itself not working correctly: GRUB not beeing able to read a pool because of incompatible features for example.

Not ideal of course but I don't think data loss is a possibility here.

I think the overlay would be a good solution. This way we can be sure the change propagates through to everything that uses it in a pure and well-defined manner.  
If you explicitly need the stable ZFS somewhere, you can simply reference it directly via `zfsStable` but the meaning of the `zfs` package as a whole would simply be decided by `boot.zfs.enableUnstable`. Kinda intuitive actually.

Would it be feasible to make hydra build every ZFS dependent package with zfsUnstable too? That way we could prevent local builds. 
Although I'm not sure how bad those would be anyways, how many ZFS-dependent packages do we have, how many of those would not have to be built locally usually and how long would that take?
