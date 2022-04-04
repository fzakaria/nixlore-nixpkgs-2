From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cross-compilation.chapter.md: give examples of all depFooBar cases
Date: Mon, 04 Apr 2022 21:04:00 +0000
Message-ID: <166991.rc842139526@nixpkgs.nixlore.dev>
In-Reply-To: <166991.rc841844677@nixpkgs.nixlore.dev>
References: <166991@nixpkgs.nixlore.dev> <166991.rc841844677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166991#discussion_r842139526
X-GitHub-Login: Ericson2314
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

In the slides linked below, I used some humorous concrete platforms: `i386-linux`, `powerpc-illlumos`, `sparc-windows`, `mips-darwin`, `riscv-sel4`.

Perhaps something like that might be better than `foo`, `bar`, `baz` while continuing to not imply there are is "global" build, host, and target?
