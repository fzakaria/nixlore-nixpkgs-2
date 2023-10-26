From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stdenv: remove assumption of exactly two cross stages
Date: Thu, 26 Oct 2023 03:35:10 +0000
Message-ID: <251299.c1780362452@nixpkgs.nixlore.dev>
In-Reply-To: <251299@nixpkgs.nixlore.dev>
References: <251299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251299#issuecomment-1780362452
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've revised this to:

> eliminate all the `libcCrossChooser` and simply reuse **the relevant stages from** `stdenv/linux`

(Text moved to https://github.com/NixOS/nixpkgs/issues/263684 since it will remain useful even after this PR is closed).

> This is funny to me because I sort of wanted to go in the opposite direction: the native bootstraps do not need all these stages

It's actually the other way around: our native bootstrap has *more* steps than our cross bootstrap.

> The `linux` bootstrap is totally overfit to GCC, and the current cross bootstrapping works with LLVM or GCC.

Don't worry; I have absolutely no intention of reducing our cross bootstrap's capability.  If I can't make it work for every case in `tests.cross.sanity`, I will not undraftify it.  Obviously that includes LLVM!

It's quite likely that the end result will have certain stages skipped as totally unnecessary if `isLLVM`.  Then you'll have a nice concise example to point at in order to show people how much better LLVM's build process is than GCC's!
