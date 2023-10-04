From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: cherry-pick fix for CVE-2023-4911 "Looney Tunables"
Date: Wed, 04 Oct 2023 01:59:17 +0000
Message-ID: <258856.c1746011333@nixpkgs.nixlore.dev>
In-Reply-To: <258856@nixpkgs.nixlore.dev>
References: <258856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258856#issuecomment-1746011333
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this should be equivalent or am I missing something?

What you wrote will build glibc twice... first it will build an unpatched `glibc` and use that to build `curl` and `fetchPatch` in order to download the fix.  Then it will rebuild `glibc` a second time with the fix.

For personal use, probably not a big deal.  Avoiding build-everything-twice is why I had to put a copy of the patch in the PR.

You might be able to avoid this by using `fetchurlBoot` and the cgit url for the single-file patch (it's nice that cgit offers this!)  [The URL you want](https://sourceware.org/git/?p=glibc.git;a=blobdiff_plain;f=elf%2Fdl-tunables.c;h=cae67efa0aacb9984c49874dcb95f170ecd1d86d;hp=62b7332d95b61ce3428040522271f6e93e9d53ed;hb=1056e5b4c3f2d90ed2b4a55f96add28da2f4c8fa;hpb=0d5f9ea97f1b39f2a855756078771673a68497e1) is the one that's ~in the `.nix` file in my PR as a comment~ at the top of the `.patch` file in this PR.  We can't do this in nixpkgs either though, because the patches that cgit spits out aren't guaranteed to be bit-for-bit identical when you upgrade cgit -- things like header formatting and whitespace often change.

PS, you can drop the `rec` keyword.
