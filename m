From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.importApply: init
Date: Mon, 29 Jul 2024 12:01:11 +0000
Message-ID: <230588.c2255744625@nixpkgs.nixlore.dev>
In-Reply-To: <230588@nixpkgs.nixlore.dev>
References: <230588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230588#issuecomment-2255744625
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a decentralized situation, where modules come from multiple repos, we'd have to assign more semantics to path lookups `<path>`.
Specifically, when referencing an input, which flake should it come from? Should it refer to the flake where the module is defined, or should it refer to the flake that imports it?

This is an instance of the main problem with path lookups, which is that they provide an extra, global context (global state if you will) that is hard to define and manipulate.

Meanwhile we have a lambda calculus inspired language, in which these things can already be expressed more explicitly and hermetically, without path lookups.
In other words, we replace an redundant, problematic, underdeveloped feature by reuse of the well developed core language.

It would perhaps be possible to develop the path lookup system to be usable with flakes somehow, but this has a significant opportunity cost, and will present a complex language feature that users will have to learn.
It would be far too risky to do this before developing and validating the required logic for this by using the language itself, which in my view we have hardly only started to do. If we get it wrong _again_, we are likely to be stuck with it, or half-stuck like flakes.

I guess fast adoption is a fun problem to have, but it also comes with a responsibility to handle significant features like this proactively and deliver an actual complete solution.
Speaking of flakes, a complete solution to the problem would also involve dependency version management built into flakes and/or the module system.

I guess it would help to talk about a specific example and how first class dependency management might look (ie using a library to implement it), but I feel like I'm already getting way off topic here.
