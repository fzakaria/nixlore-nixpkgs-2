From: "HolgerPeters" <HolgerPeters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hg-git: 0.8.12 -> 0.9.0
Date: Thu, 28 Jan 2021 20:41:24 +0000
Message-ID: <110832.c769375066@nixpkgs.nixlore.dev>
In-Reply-To: <110832@nixpkgs.nixlore.dev>
References: <110832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110832#issuecomment-769375066
X-GitHub-Login: HolgerPeters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, after having a repo that allowed me to build packages, I have realized two things

1. it seems that on python 2(mercurial 4) brotli is needed as a dependency https://foss.heptapod.net/mercurial/hg-git/-/issues/326 and I guess it makes sense to have that for both hg 4 and 5.
2. mercurial 4 works with the updated hg-git so there is no need to maintain the old hg-git version in parallel and I removed that part from the PR.

I was able to build mercurial 4 and mercurial 5 this way and could clone git repositories using `hg clone ....` once I enabled hggit in the mercurial configuration.
