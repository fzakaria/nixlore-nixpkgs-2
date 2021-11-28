From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] haskellPackages: improve LLVM handling for GHC
Date: Sun, 28 Nov 2021 19:13:04 +0000
Message-ID: <147260.c981136296@nixpkgs.nixlore.dev>
In-Reply-To: <147260@nixpkgs.nixlore.dev>
References: <147260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147260#issuecomment-981136296
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like everything worked out. Aside from some flaky test suites, there is only one regression, namely `haskellPackages.risc386` on `aarch64-linux` which fails due to a crash (bug) in LLVM. This seems to be due to our upgrade to LLVM 12, not our changes to GHC's packaging which is great.

Some stuff I have in mind is still pending which I'll tackle some other time:

* `ghcWithPackages`/`ghcWithHoogle` refactors (#146770)
* Set absolute paths in the binary GHCs' `settings` files as well (this is not urgent since our binary GHCs just need to be good enough to build the proper GHCs, but still nicer overall; since it's easy enough to test, it's just a matter of slipping in a set rebuild at some point (maybe even via staging?))
* Have an absolute path for `touch` in `settings` (this is not supported by upstream at the moment, maybe we should try to get a patch in?)

Some of the changes here will be backported as #147404, but mostly the LLVM upgrades. 17b8b5a4dc5a49d83d508cb66c6ac2f0bb9fa39b would be very cool to backport, but I'd like to see if there are any downstream issues first. Backporting after release has the issue that this is a *subtle* breaking change since LLVM would no longer be in `PATH` in derivations that use a GHC with LLVM, but not sure if anyone relies on this behavior.
