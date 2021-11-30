From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: assert that host->target == build->target tools
Date: Tue, 30 Nov 2021 11:27:36 +0000
Message-ID: <147966.c982547203@nixpkgs.nixlore.dev>
In-Reply-To: <147966@nixpkgs.nixlore.dev>
References: <147966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147966#issuecomment-982547203
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sternenseemann Err now we are getting into the issue that GHC's outer build system requires build == host. Those commands are run at build time too, and don't just end up in the config file.

Right, I was a bit tired yesterday and for some reason assumed that `config.mk.in` would only relate to `settings`… It seems that the intention is to rely on `PATH` for both the build->target and later the host->target tools (which are assumed to be named the same).

So if we want to cross-compile GHC at some point, we'd need to mess with `settings` after installing as things stand, swapping out the left over build->target tools from compiling with the proper host->target tools. For this the `ghc-settings` tool idea of @angerman would be useful indeed.

For now, I'd then propose that we just add an `assert pkgsHostTarget.targetPackages.stdenv.cc == pkgsBuildTarget.targetPackages.stdenv.cc`?
