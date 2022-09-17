From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/systems/parse.nix: mkSkeletonFromList: improve readability
Date: Sat, 17 Sep 2022 03:53:37 +0000
Message-ID: <180964.c1249991793@nixpkgs.nixlore.dev>
In-Reply-To: <180964@nixpkgs.nixlore.dev>
References: <180964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180964#issuecomment-1249991793
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @sternenseemann @Ericson2314 @alyssais @nbp

I want to submit other changes which will create a merge conflict with this PR.  What should I do?

We're starting to run into a lot more problems with calling Musl an ABI.  Nixpkgs needs understand that "big-endian 64-bit powerpc on Musl always uses the ELFv2 ABI (see #182807)", but since nixpkgs thinks that Musl is an ABI there is no way to express this other than special-purpose hackery like #191436.  The fact that `{build,host,target}Platform` don't have separate fields for libc and abi which can be matched independently is the main obstacle.  Fixing that will create a merge conflict with this PR.

I've radically shortened the description at the top of this PR in the hope of attracting some kind of review.
