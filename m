From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Fri, 19 Nov 2021 15:10:46 +0000
Message-ID: <122420.c974153753@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-974153753
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

macOS support is a huge overhead for maintaining QEMU in Nixpkgs even without adding a huge new bundle of patches to the mix.  The [last update](https://github.com/NixOS/nixpkgs/pull/135877) was delayed for weeks because of macOS issues.  (For this reason I've started the next QEMU update [already](https://github.com/NixOS/nixpkgs/pull/146526), even though it won't be out for another couple of weeks.)  If I had to rebase a huge patchset (which I can't test beyond checking it applies) every time I updated the package as well, it would be even more difficult.

As I think you know, portability is extremely important to me.  I think it's very important that people on non-Linux platforms can run NixOS tests.  I've put a huge amount of work into bringing Nix to new platforms.  But in this case, I _really_ think it's important that we approach this upstream first.  If we accept these patches, we'll probably be maintaining them forever, because then who's going to be motivated to get them upstream?  As I'm the only active QEMU maintainer in Nixpkgs, a lot of the maintenance is going to fall to me, but I can't do that work, because I don't use macOS.

Besides, it looks like we're in a great position to get these upstream.  It looks to me like the odds are pretty good the series will be accepted after one or maybe two more rounds of revisions.  We could get this into 6.3.0 if we tried, and once it's accepted upstream (and therefore we're not solely responsible for maintaining it), I wouldn't even mind backporting the patches to whatever release is currently in Nixpkgs at that time.

> Note that we have plenty of such patches, for example around systemd.

The differences there are:

- The systemd patches are either for Nixpkgs-specific behaviour, or (in the case of the Musl patches) they're developed externally, and we don't need to maintain them ourselves.
- Systemd upstream is not interested in the Nixpkgs or Musl patches, so patching is the only way we can ever provide the required functionality.
- It's considered acceptable for the Musl patches to break completely (even to fail to apply) when updating systemd.  I don't think macOS users would be happy if we just ignored their platform every time we updated QEMU.
