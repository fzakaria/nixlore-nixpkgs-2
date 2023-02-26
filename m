From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghcHEAD: 9.7.20221224 -> 9.7.20230217
Date: Sun, 26 Feb 2023 20:01:37 +0000
Message-ID: <217168.c1445453405@nixpkgs.nixlore.dev>
In-Reply-To: <217168@nixpkgs.nixlore.dev>
References: <217168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217168#issuecomment-1445453405
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As an update:

* Building a cross-compiler with hadrian should now work on darwin, as upstream fixed their ar bug.
* JS backend is less broken now that we disable shared libs correctly, however building libraries still doesn't work as `llvm-ranlib` crashes: https://github.com/llvm/llvm-project/issues/60949. I brought this up in `#ghc`, but not sure how aware upstream is of this problem.
* `pkgsStatic.buildPackages.haskell.compiler.ghcHEAD` gets further now, but eventually explodes when hadrian tries to build a debug+shared version of the RTS libHS – to be debugged, but this is not a regression. Not using `fully_static` definitely turns out to be the right call, since that also tries to statically link the GHC executable which doesn't work in `pkgsStatic.buildPackages`.

The JS problem is known and not actionable and there's an issue for `pkgsStatic` – I'll figure it out eventually. For now we can merge this update given that we are okay with renaming `js-unknown-ghcjs` to `javascript-unknown-ghcjs`.
