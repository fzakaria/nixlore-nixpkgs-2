From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix GHC bootstrap in pkgsMusl and include patch for binutils/16177
Date: Wed, 18 Nov 2020 05:09:32 +0000
Message-ID: <103183.c729426308@nixpkgs.nixlore.dev>
In-Reply-To: <103183@nixpkgs.nixlore.dev>
References: <103183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103183#issuecomment-729426308
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nb --argstr crossSystem "armv7l-linux" -A pkgsMusl.haskell.packages.ghc901.hello` fails building `ghc901` so I can't test (although it's outside the scope of this PR)

```
/nix/store/79rshjqnibwcx468m4i31wnmasaj6nf4-binutils-2.31.1/bin/ld: /build/ghc-9.0.0.20200925/compiler/stage1/build/libHSghc-9.0.0.20200925.a(Plugins.o): in function `ghc_GHCziDriverziPlugins_keepRenamedSource_info':
(.text+0x245c): undefined reference to `ghc_GHCziCoreziOptziMonad_zdfxMonadCoreM_closure'
/nix/store/79rshjqnibwcx468m4i31wnmasaj6nf4-binutils-2.31.1/bin/ld: /build/ghc-9.0.0.20200925/compiler/stage1/build/libHSghc-9.0.0.20200925.a(Plugins.o): in function `ghc_GHCziDriverziPlugins_defaultPluginzux_info':
(.text+0x2494): undefined reference to `ghc_GHCziCoreziOptziMonad_zdfxMonadCoreM_closure'
collect2: error: ld returned 1 exit status
`gcc' failed in phase `Linker'. (Exit code: 1)
make[1]: *** [ghc/ghc.mk:124: ghc/stage1/build/tmp/ghc-stage1] Error 1
make: *** [Makefile:126: all] Error 2
builder for '/nix/store/d2pa11x0pc80wlqdaxaxk2g6n6kd4lbl-ghc-9.0.0.20200925.drv' failed with exit code 2
```
