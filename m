From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc on musl: Crude hack to allow integer-simple
Date: Sun, 19 Sep 2021 13:07:12 +0000
Message-ID: <138429.c922471045@nixpkgs.nixlore.dev>
In-Reply-To: <138429@nixpkgs.nixlore.dev>
References: <138429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138429#issuecomment-922471045
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Answering https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922443078

> is a fix along the lines of #138429 the wrong direction?

Based on my write-up https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922452843 just now, this PR is probably not the "proper fix".

It is `pkgsMusl.haskell.compiler.ghc8102BinaryMinimal` that should be fixed (it forgets its GMP path), not the compilers that are compiled with it.

That said, `ghc8102BinaryMinimal` is mainly used to bootstrap other compilers, so injecting the GMP dependencies into the derivations of those compilers looks like a **reasonable workaround**.

It would be very beneficial though to check that `gmp` is no longer referred to at all by the bootstrapped compilers, or leaked into the outputs built with them (as people use `integer-simple` specifically to be sure not to have a `gmp` dependency). Even better to assert it programmatically, but I don't know how to do that; https://github.com/NixOS/nixpkgs/pull/130441#issuecomment-922278984 mentioned `disallowedRequisites` but I don't know yet what that is.
