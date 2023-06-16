From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Fri, 16 Jun 2023 22:21:27 +0000
Message-ID: <238154.c1595383555@nixpkgs.nixlore.dev>
In-Reply-To: <238154@nixpkgs.nixlore.dev>
References: <238154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1595383555
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm testing builds on a pretty large matrix of target platforms and gcc versions.

In spite of this, I have the nagging feeling that this is going to break some obscure gcc version on an infrequently-used platform.  I've tried to keep this PR `master`-eligible (i.e. no mass-rebuilds) so that if that kind of breakage does happen,

1. People will be able to find the cause (this PR) without having to `git bisect` across a merge of `staging` into `master`
2. The fix PR can go to `master` instead of `staging`.
