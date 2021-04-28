From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] julia: cleanup/reorganisation
Date: Wed, 28 Apr 2021 01:12:14 +0000
Message-ID: <117881.c828066044@nixpkgs.nixlore.dev>
In-Reply-To: <117881@nixpkgs.nixlore.dev>
References: <117881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117881#issuecomment-828066044
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue 27 Apr 2021, Samuel Ainsworth wrote:
> 
> > It passes on my Intel and AMD boxes as-is. The errors you have there look like potentially BLAS-related to me (Are they the same as the ones you reported previously in your v1.6.0 PR? I seem to recall seeing something like it reported by someone else for Nixpkgs on GitHub). If you want to confirm if they are OpenBLAS issues, could you try the expression I have for v1.6.1? [1] It patches the official binary release and if you see the same issues with it my only guess would be that OpenBLAS has issues (that should be reported upstream) with whatever hardware you are running. [1]: https://git.sr.ht/~ninjin/nixpkgs/commit/ed7861d785aabaa75c3976b37736412d9a95a18c
> 
> Yeah, these test failures look very similar to what I was seeing before. I ran the build on an AWS c5.24xlarge instance. It's running NixOS 20.09.3301.42809feaa9f (Nightingale). Am I right to conclude that this is some kind of bug in nixpkgs build of `blas` running on this platform? I'm honestly not sure what else could be going on here.

To me, it looks like either a bug coming through the Nixpkgs or Julia OpenBLAS that must be related to the hardware you are running on as the same tests passes when using a deterministic build system on other machines. To rule out which, just run the v1.6.1 expression with the patched binary [1] and then something like (from memory, syntax not tested):

    julia --check-bounds=yes --startup-file=no --depwarn=error `julia -e 'println(joinpath(Sys.BINDIR, Base.DATAROOTDIR, "julia/test/runtests.jl"))'`

[1]: https://git.sr.ht/~ninjin/nixpkgs/commit/de66b5818f50eb6a3e67d129d5e38f6f6681031a

Since this will be built with the official vendorised version of OpenBLAS, we will be able to tell who is “at fault”. If it is gives you the same errors, drop a line in #linear-algebra on the Julia Slack with the `versioninfo()` for the instance as the people over there are usually very familiar with BLAS in general. On the other hand, if it passes, I would have a look at exactly which version and which patches of OpenBLAS that Julia builds with officially and also check both the OpenBLAS and Julia issue tracker to see if anything akin to those errors pop up.
