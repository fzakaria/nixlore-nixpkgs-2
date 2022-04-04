From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cross-compilation.chapter.md: give examples of all depFooBar cases
Date: Mon, 04 Apr 2022 20:51:44 +0000
Message-ID: <166991.rc842130444@nixpkgs.nixlore.dev>
In-Reply-To: <166991.rc841839916@nixpkgs.nixlore.dev>
References: <166991@nixpkgs.nixlore.dev> <166991.rc841839916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166991#discussion_r842130444
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/cross-compilation.chapter.md b/doc/stdenv/cross-compilation.chapter.md
> @@ -78,21 +78,46 @@ If both the dependency and depending packages aren't compilers or other machine-
> [...]
> +| build → target  | build                      | target                       |
> +| host → *        | host                       | (none)                       |
> +| host → host     | host                       | host                         |
> +| host → target   | host                       | target                       |
> +| target → *      | target                     | (none)                       |
> +| target → target | target                     | target                       |
> +
> +Let's use `g++` as an example to make this table clearer.  `g++` is a C++ compiler written in C.  Suppose we are building `g++` with a `(build, host, target)` platform triple of `(foo, bar, baz)`.  This means we are using a `foo`-machine to build a copy of `g++` which will run on a `bar`-machine and emit binaries for the `baz`-machine.

Yikes.  Yeah, it's been a long long long time since I worked on GCC.  My first draft of this PR used gcj (the java frontend) as an example, and then I found out that it had been removed six years ago.

I'll find another example of a gcc frontend that isn't writing in its own language and submit a follow-up PR.  I think the `go` frontend (gccgo) has this property.  The Rust frontend is (AFAICT) out-of-tree.  Let me know if you can think of a better frontend, especially if there is one that links a JIT to its output.
