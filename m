From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/inspect.nix: replace isPowerPC with isPower32BigEndian
Date: Tue, 26 Apr 2022 00:50:44 +0000
Message-ID: <168113.c1109180723@nixpkgs.nixlore.dev>
In-Reply-To: <168113@nixpkgs.nixlore.dev>
References: <168113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1109180723
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann in [this comment](https://github.com/NixOS/nixpkgs/pull/168113#issuecomment-1094450962), were you suggesting that the following substitutions be made (on top of this PR)?

```
s_isPower64_isPowerPc64_
s_isPower32_isPowerPc32_
s_isPower32BigEndian_isPowerPc32BigEndian_
```

I am fine with that.  I originally picked `isPower` because the architecture is called "POWER" (up until version 10, where they decapitalized it to "Power 10").  "Power PC" was a marketing name used for a subset of IBM/Motorola's POWER-architecture processors.  Every "Power PC" branded CPU is a POWER architecture CPU but not vice versa.

On the other hand, the autoconf/gcc multiarch tuple for this architecture is `powerpc[64][le]`, and I'm generally in favor of using the autoconf/gcc multiarch taxonomy wherever possible.  There are way too many competing taxonomies in the open source corpus.

So really it doesn't matter to me.  If you were asking for the substitutions above just say so and I will implement them (and also update #168111 which I pushed for a merge of because I needed to use that predicate in other PRs).  At this point it's still very easy to make changes like this, and I don't have a strong preference one way or the other.
