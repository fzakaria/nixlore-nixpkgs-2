From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Tue, 27 Apr 2021 13:19:39 +0000
Message-ID: <117881.c827600697@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-827600697
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon 26 Apr 2021, Samuel Ainsworth wrote:
> 
> I just tried building this PR on NixOS and got a bunch of test errors: https://gist.github.com/samuela/4749ff5e21fce9226427a85d57c5eba2. Is the linux julia_16 build known to not be passing the tests yet?

It passes on my Intel and AMD boxes as-is. The errors you have there look like potentially BLAS-related to me (Are they the same as the ones you reported previously in your v1.6.0 PR? I seem to recall seeing something like it reported by someone else for Nixpkgs on GitHub). If you want to confirm if they are OpenBLAS issues, could you try the expression I have for v1.6.1? [1] It patches the official binary release and if you see the same issues with it my only guess would be that OpenBLAS has issues (that should be reported upstream) with whatever hardware you are running.

[1]: https://git.sr.ht/~ninjin/nixpkgs/commit/ed7861d785aabaa75c3976b37736412d9a95a18c
