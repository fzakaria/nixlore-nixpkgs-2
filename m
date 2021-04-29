From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_15: failures in the official test suite
Date: Thu, 29 Apr 2021 05:46:27 +0000
Message-ID: <121101.c828955949@nixpkgs.nixlore.dev>
In-Reply-To: <121101@nixpkgs.nixlore.dev>
References: <121101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121101#issuecomment-828955949
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed 28 Apr 2021, Samuel Ainsworth wrote:
> 
> After poking around at this for a few hours I am truly stumped. I began with the assumption that `blas` was to blame. So I proceeded by letting julia vendor in its own version of BLAS, and dropping the dependency on the nixpkgs `blas`. That didn't work, so I proceeded to one-by-one vendor in each dependency that has anything to do with numerics: blas, lapack, openlibm, mpfr, fftw, fftwSinglePrec, openspecfun. That leaves only libunwind, readline, utf8proc, zlib, curl, libgit2, and pcre2 as non-vendored dependencies. And yet still it fails the tests... Here's what I ended up with for anyone who's curious: https://gist.github.com/samuela/b50a0515fd70934f137518f7fc5e608f.
> 
> So I think we just mark `julia_15` as broken and move on with our lives. @ninjin has a sick 1.6 derivation that does pass all the tests anyhow so people ought to just use that instead.
> 
> If anyone has any other ideas, do let me know! I'd be really curious to get to the bottom of this.

Odd, not seeing anything obvious apart from encouraging you to use `doCheckInstall` rather than `doCheck` as the former usually gets rid of a few spurious failures. If you do have a log I could have a look, although just like you I am inclined to think that we are better off leaving `julia_15` marked as broken and moving to correct the state of things with a “clean” `julia_16` expression.

If you are truly dedicated to get to the bottom of this, you could hypothetically grab my Julia fork [1] and apply my BinaryBuilder patch on `master` to `release-1.5` to see if you can build the whole thing from source. Just beware that if you run `make testall` you are likely to get at least some failures for `Sockets` and friends depending on your network setup, but I guess we are mainly interested in the linear algebra portions anyway.

[1]: https://sr.ht/~ninjin/julia-nix
