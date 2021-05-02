From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/boot: add /var/lib/nixos to pathsNeededForBoot
Date: Sun, 02 May 2021 19:15:08 +0000
Message-ID: <112823.c830857403@nixpkgs.nixlore.dev>
In-Reply-To: <112823@nixpkgs.nixlore.dev>
References: <112823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112823#issuecomment-830857403
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes. Also booting NixOS on a fresh partition works. It just doesn't behave as expected in the case that `/var/lib/nixos` (an implementation detail of NixOS) is on a different partition. In this case something that is an implementation detail has leaked into the users configuration.
> From my current perspective it is a bug in `nix-community/impermanence` that should be fixed there. If you mutate the systems mount table in a way that isn't intended you are basically on your own.

Ah, I feel I misexplained: I put `/var/lib/nixos` on its own ZFS filesystem due to splitting up the various directories in `/var/lib` between ephemeral and persistent filesystems, as suggested in https://grahamc.com/blog/nixos-on-zfs. This isn't related to impermanence and would have occurred had the root filesystem been a tmpfs, etc as well. Most other people who have done this have probably only put `/var/lib` or just `/var` on its own filesystem (or as a subdirectory of a state filesystem, etc), and thus would not have run into this issue.

> I am not yet decided if, from NixOS perspective, it is fair to assume that `/var/lib` is sufficient. it is kind of a philosophical conversation to have.

Given that `/var/lib/nixos` is used at boot, and NixOS shouldn't need to know whether it has a mountpoint of its own or not, I'm inclined to say yes. If we put systemd in the initrd, we'll probably have a unit for this regardless, IIUC.

> My initial hesitation comes due to the chance of "feature creep" in NixOS. We should only carry "features" that we actually know are there and that are reassured to be working by having them tested in some way or another.

I feel that them being advocated and written about by several of the core contributors counts as a feature?

> The proper fix for this is probably checking if `/var/lib/nixos` has a mountpoint and only then requiring it for system boot. This is essential the same fix as the one you proposed but makes that very case specific. It opens the opportunity to properly document that case and also ensures that systems (without that change) don't carry those modifications. In this case it is basically bike shedding about which fix to use but if this were to be a larger fix I'd bring up the same argument and approach.

Well, it's a bit of a hardcoded approach to even put this all in one place. Having a more structured approach would be nice (and I think this would come with systemd, as I mentioned above?). I think I'd disagree about predicating this; it's already a no-op if there's no filesystem declared for it (if you have a root partition only, for instance, all of the other directories are implicitly present, due to their hierarchical nature), which makes this really into a list of directories used at boot, not filesystems. We could also split this list into one line each, and add a comment for every directory which is specifically depended on, but the blame should make it evident where this came from at the very least.

> tl;dr: Your fix is fine and I am not opposed to it. It would just be better if we wouldn't have to care about implementation details leaking and/or if we could programmatically enforce that this doesn't happen again (with another path).

I agree. I'd definitely prefer if there were a structured option which was set at the location of use, rather than what we currently have.
