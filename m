From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sun, 21 Nov 2021 05:40:03 +0000
Message-ID: <146583.c974759462@nixpkgs.nixlore.dev>
In-Reply-To: <146583@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#issuecomment-974759462
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly is used from `llvmPackages`? `llvmPackages.llvm` should _also_ be target agnostic, so we should start there.

`llvmPackages.llvm` is already target agnostic now and doesn't matter here. Currently it's `clang` that matters. And if `depsHostHost` works, we should move all of these pkgs below into it.

https://github.com/NixOS/nixpkgs/blob/84c6308b80acc824493a09dd4713ef2e4333c65a/pkgs/development/libraries/mesa/default.nix#L147

But I really don't want a mass rebuild here so this can go to 21.11 easily (at most a simple backport).

BTW: What's the current behavior of directly using another drv in string interpolation in drv? Does it act like `nativeBuildInputs`, `buildInputs`, or neither? Though `mesa` doesn't have trouble here since they are all target agnostic.
https://github.com/NixOS/nixpkgs/blob/84c6308b80acc824493a09dd4713ef2e4333c65a/pkgs/development/libraries/mesa/default.nix#L102-L104
