From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix segfaults on ppc64
Date: Sat, 31 Oct 2020 11:36:40 +0000
Message-ID: <101315.c719921821@nixpkgs.nixlore.dev>
In-Reply-To: <101315@nixpkgs.nixlore.dev>
References: <101315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101315#issuecomment-719921821
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh right, I misremembered … it wasn't actually fixed upstream, I added the patch to my local overlay (in a really hacky way) and forgot about it. Adding the patch in nixpkgs proper like this sounds like a better medium-term solution (the long-term solution would of course be updating all the packages to newer versions of boost).

Thanks for the offer, but I've already gone through the 'revival' process for my installation a week or two ago. In fact, I was about to start PRing some of the changes I'm using, but then I rebased my nixpkgs branch and suddenly Firefox wouldn't build anymore (segfault while compiling a Rust component). Since both downgrading to the version used before the rebase and downgrading Rust by one version didn't 'fix' it I started a system-wide bisection (great that we can do this in NixOS, but it does take a long time, the better part of 3 days in my case, though that was mostly because x265 was broken for part of the range, so I needed to find the fix (which is where I saw your name first)). I was told that the real culprit is probably https://github.com/rust-lang/rust/issues/74551 (and the reason why downgrading one version didn't stop the failure from occurring was that the Rust version used for firefox was changed directly from 1.44 to 1.46, skipping 1.45 which I tried, and which is also affected), the solution to which seems to be 'update LLVM' which I intend to test later today. /ramble

Anyway, looking forward to making Nix great on ppc64le together (and maybe even ppc64 too? maybe a fun little project when it works well on LE :D) If you don't mind, I'll be CCing you on my future PRs, so you can weigh in if you have a better solution for something.
