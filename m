From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve-ng: add to top-level packages
Date: Wed, 19 Oct 2022 13:26:32 +0000
Message-ID: <196646.c1284016498@nixpkgs.nixlore.dev>
In-Reply-To: <196646@nixpkgs.nixlore.dev>
References: <196646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196646#issuecomment-1284016498
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't build on darwin. It appears that `hsc2hs` calls the C compiler rather than the C++ one.
`-std=c++17` is required for compiling against Nix.
Perhaps `clang++` can be passed as the `--cc`: https://ghc.gitlab.haskell.org/ghc/doc/users_guide/utils.html#writing-haskell-interfaces-to-c-code-hsc2hs
cc @Gabriella439
