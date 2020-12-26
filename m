From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sat, 26 Dec 2020 09:12:00 +0000
Message-ID: <105026.c751337324@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-751337324
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyone know of aarch64-apple-darwin bootstrap tools for GHC or Rustc? Can't find much although it looks like some people have a compiler working.

@matthewbauer sorry, didn't see this earlier there is https://gitlab.haskell.org/ghc/ghc/-/issues/18664, GHC is relatively straight forwards to bootstrap on Apple Silicon thanks to Rosetta2.

1. Build a stage2 cross compiler using a x86_64 ghc + a cross prefixed toolchain (nix will usually provide this if you ask it for a cross C toolchain).
2. Use the cross compiler, together with a native + cross prefixed toolchain (or mess with the settings file) to build a native compiler.

The first ghc that makes sense on arm is 8.10.3, anything prior is definitely unsound in threaded mode. It will be slower as it uses the LLVM backend and that is inherently slower. 9.2 might have a native aarch64 codegen and should be on par or close to (build time wise) with the native code gen for x86_64.
