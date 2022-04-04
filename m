From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cross-compilation.chapter.md: give examples of all depFooBar cases
Date: Mon, 04 Apr 2022 20:53:22 +0000
Message-ID: <166991.rc842131578@nixpkgs.nixlore.dev>
In-Reply-To: <166991.rc841844677@nixpkgs.nixlore.dev>
References: <166991@nixpkgs.nixlore.dev> <166991.rc841844677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166991#discussion_r842131578
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -78,21 +78,46 @@ If both the dependency and depending packages aren't compilers or other machine-
> [...]
> +
> +Let's use `g++` as an example to make this table clearer.  `g++` is a C++ compiler written in C.  Suppose we are building `g++` with a `(build, host, target)` platform triple of `(foo, bar, baz)`.  This means we are using a `foo`-machine to build a copy of `g++` which will run on a `bar`-machine and emit binaries for the `baz`-machine.
> +
> +* `g++` links against the host platform's `glibc` C library, which is a "host→ *" dependency with a triple of `(bar, bar, *)`.  Since it is a library, not a compiler, it has no "target".
> +
> +* Since `g++` is written in C, the `gcc` compiler used to compile it is a "build→ host" dependency of `g++` with a triple of `(foo, foo, bar)`.  This compiler runs on the build platform and emits code for the host platform.
> +
> +* `gcc` links against the build platform's `glibc` C library, which is a "build→ *" dependency with a triple of `(foo, foo, *)`.  Since it is a library, not a compiler, it has no "target".

> We could even go into more detail and say `(?, foo, *)` because the build platform doesn't matter. Afterwards, then say it is also `foo` by convention.

Thanks, I'll include that in the follow-up PR.

Also, would you be offended if I changed `foo`, `bar`, and `baz` to `B`, `H`, and `T` respectively?  The example is already very complicated and I feel like having to remember that "`foo` is the build, `bar` is the host, and `T` is the target" without some kind of mnemonic is an extra burden on the reader.
