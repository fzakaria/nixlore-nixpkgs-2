From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxManualConfig: add pahole to moduleBuildDependencies
Date: Tue, 21 Mar 2023 21:21:13 +0000
Message-ID: <222337.c1478595654@nixpkgs.nixlore.dev>
In-Reply-To: <222337@nixpkgs.nixlore.dev>
References: <222337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222337#issuecomment-1478595654
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before https://github.com/NixOS/nixpkgs/pull/221707, out of tree module builds had lines like this:

```
Skipping BTF generation for /build/source/kernel/linux/ena/ena.ko due to unavailability of vmlinux
```

And then, after https://github.com/NixOS/nixpkgs/pull/221707, those lines went away, and they started failing due to not having pahole.

So what happened here is that we had a bug, which was that vmlinux was not available where out-of-tree module builds expected it to be, and when I moved vmlinux so it was in the right place for the GDB scripts, I fixed that bug by accident.  That introduced a new bug, which was that out-of-tree modules would try to generate BTF, but fail due to not having pahole.  When I added pahole in this PR, that fixed that bug too.  So I think everything is good now.
