From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nice to have: armv7l-linux binary GHC in 9.2 or 9.4 series
Date: Tue, 04 Oct 2022 12:44:06 +0000
Message-ID: <193058.c1266938098@nixpkgs.nixlore.dev>
In-Reply-To: <193058@nixpkgs.nixlore.dev>
References: <193058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193058#issuecomment-1266938098
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, how far did previous efforts at building `ghc` with `hostPlatform!=buildPlatform` get?

I agree with you that this is probably the best option for the long term – we should probably open an issue for implementing this. It definitely used to be possible, but:

* It regressed in hadrian, see [ghc#22006](https://gitlab.haskell.org/ghc/ghc/-/issues/22006) (ignore my initial misconception about the GHC build system in that thread).
* The way it works is quite ugly: You need to configure GHC the same as you would the GHC cross compiler targeting the host platform, i.e. you need to pass `--host=${stdenv.buildPlatform.config}`, `--target=${stdenv.hostPlatform.config}` (cross compiling a cross compiler is not possible at all!). The difference to the `build->host` cross compiler is then that you build until GHC Stage 2 instead of Stage 1, i.e. let the cross compiler rebuild GHC one more time – which will of course only be executable on the platform it targets.
* There would be a correctness issue for building a cross-compiled GHC: In an effort to shrink the shell wrapper for GHC (which isn't gone yet sadly) and to prevent the wrong tools from being used by accident I've started passing more and more absolute paths to GHCs configure step. The problem is that GHC's build system only really distinguishes between tools for build and tools for target (this is also a reason why you can't build a GHC with three different platforms) – this means practically that the `build->target` tools will leak into the final GHC, so building a GHC hinges on the invariant that `build->target == host->target` (in fact we have an assert for this). To cross compile GHC we'll need to work around this issue by modifying the `ghc.settings` file after the build process – this is hopefully the only place where these references exist.

Overall I think it's worth undertaking this, but it's a big job. Also GHC upstream doesn't test this (to my knowledge) and the whole thing feels a bit like an accidental possiblity. Getting this to work for hadrian would be great, since we'll be able to carry that forward, but realistically we'd also need it for make since hadrian seems to buggy on older GHC versions (which we'd need for bootstrapping) to switch.
