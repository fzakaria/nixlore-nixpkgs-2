From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Revive FreeBSD stdenv
Date: Fri, 08 Mar 2024 00:26:25 +0000
Message-ID: <254801.c1984834380@nixpkgs.nixlore.dev>
In-Reply-To: <254801@nixpkgs.nixlore.dev>
References: <254801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254801#issuecomment-1984834380
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should work for all sane cases, that is, cases that Linux also works for.

Let's say we support FreeBSD versions 13 and 14. Our default userland is therefore going to be 13, and any change to that will change derivation hashes. Therefore, if there is a 14 system servicing builds for a 13 system, it will still be using the 13 userland in its build jail, and so the binaries will link on the 13 system. However, there is always the possibility that the build system probes the kernel directly for capabilities, which can be argued to be acceptable for a non-cross build. I believe that this will also break things on Linux. True forwards compatibility, i.e. the ability for e.g. a static binary built on a new kernel to run on an old kernel, can only exist with extensive compiler or library support (fallbacks!), which is not realistic to expect in all cases.

fwiw, we can also [spoof the reported kernel version](https://reviews.freebsd.org/D1948) in the build jail, though this obviously won't affect the actual capabilities available.
