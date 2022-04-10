From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: have powerpc64le use "ppc64le" to follow PEP600
Date: Sun, 10 Apr 2022 05:19:07 +0000
Message-ID: <168083.c1094179967@nixpkgs.nixlore.dev>
In-Reply-To: <168083@nixpkgs.nixlore.dev>
References: <168083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168083#issuecomment-1094179967
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking the time to look into and explain this further. It looks like I misunderstood how `sysconfig.get_platform()` and `EXT_SUFFIX` relate. I thought that the former was simply a rearrangement of the latter.

> I'm not sure what the relevance of this is; EXT_SUFFIX uses the gcc/autoconf taxonomy, not the Python taxonomy. [...] That is, has always been, and always will be powerpc64le-linux-gnuabi.

This is not correct, Fedora did in fact have [a patch](https://src.fedoraproject.org/rpms/python3/blob/f30/f/00274-fix-arch-names.patch) to change it to `ppc64le-linux-gnu`. This is also what pip allegedly uses (or at least used) to validate the wheel name versus the system architecture, so that's why pip rejected wheels with `powerpc64` in them and this whole issue wasn't noticed initially. It appears though with Fedora 31 and onward, this patch has been removed and its Python taught to recognize both names.

Since Debian's Python gives `sysconfig.get_platform()` as `linux-ppc64le`, and I can't find evidence in [their patches](https://sources.debian.org/patches/python3.9/3.9.2-1/) that they've patched it to be this way, then it appears Nixpkgs is currently wrong and your patch is a correct solution. I retract my previous comment that your patch is the wrong approach.

However, it would be nice if you could still wait to find out if my idea to disable manylinux builds works on your system. If they do, then we know we can safely do it if this issue pops up a third time somehow...
