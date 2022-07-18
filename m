From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC: build with hadrian
Date: Mon, 18 Jul 2022 18:06:49 +0000
Message-ID: <137127.c1187995821@nixpkgs.nixlore.dev>
In-Reply-To: <137127@nixpkgs.nixlore.dev>
References: <137127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137127#issuecomment-1187995821
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that flavours and flavour transformers are not the only means of configuring a hadrian build. The [key-value configuration mechanism](https://gitlab.haskell.org/ghc/ghc/-/blob/097759f9f85ded496b21cf28e83cbdad1bf9a65b/hadrian/doc/user-settings.md#key-value-and-key-value-style-settings) is nearly as expressive as the `make` build system. I am happy to advise if you run into something that you can't work out.

The key-value settings can only set flags for different tools during the build process which is only one of the things we seem to be using, so I think especially since arbitrary combinations of those settings are possible we may need to inject a custom `UserSettings.hs` always if we want to support everything we had before.

This is the current list of `build.mk` settings we set for `build.mk` and my current knowledge of how to translate them to hadrian:

| `build.mk` | hadrian |
| --- | --- |
| `BuildFlavour` | `--flavour` |
| `BUILD_SPHINX_HTML` | `--docs` (all combinations possible?) or in custom flavour |
 | `BUILD_SPHINX_PDF` | `--docs` (all combinations possible?) or in custom flavour |
 | `HADDOCK_DOCS` | `--docs`, but does `--docs=none` disable building `haddock` altogether like it used to? Is haddock still broken when building a cross compiler? |
| `EXTRA_HADDOCK_OPTS ` | ? |
| `DYNAMIC_GHC_PROGRAMS` | part of flavour |
| `BIGNUM_BACKEND` | part of flavour or `--bignum` |
| ` Stage1Only` | [supposedly](https://gitlab.haskell.org/ghc/ghc/-/blob/master/hadrian/doc/cross-compile.md) this is no longer necessary, will hadrian build stage2 as well, though? `--freeze1`? |
| `CrossCompilePrefix` | `./configure --target=` is sufficient now? |
| `GhcLibWays` | part of flavour |
| `GhcLibHcOpts` | `*.ghc.ghc.*.opts` (?) |
| `GhcRtsHcOpts` | `*.rts.ghc.*.opts` (?) |
| `EXTRA_CC_OPTS` | `*.*.cc.*.opts` |
