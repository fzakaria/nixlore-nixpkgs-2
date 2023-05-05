From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] stdenv: begin work on 256b bootstrap i.e. Trusting Trust
Date: Fri, 05 May 2023 07:38:27 +0000
Message-ID: <227914.r1414285499@nixpkgs.nixlore.dev>
In-Reply-To: <227914@nixpkgs.nixlore.dev>
References: <227914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227914#pullrequestreview-1414285499
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is neat!

You've got a long long road ahead, but if you make it to the finish line this will be a really cool thing to have.

> The end goal of `minimal-bootstrap` will be to provide a 1:1 replica of `bootstrap-tools` + `busybox` as is used by `stdenv` today.

I'm glad to hear this.  It resolves my main concern I had when I first saw this PR: *what happens if the author loses interest and nobody else wants to maintain it?*.

I had a PR a while back that would let you *pass* a `bootstrapFiles` as an argument to `stdenv` instead of letting it decide which one to use (and expecting to know its hash)... the original idea was to use `stdenv` to build the `bootstrapFiles` and then pass it back in to re-run the whole process again ("rebootstrap") but that turned out to be not very useful.

Anyways I can resurrect that when you're ready to make the handoff.

> a 100 step process to get to gcc 4.7.4. ... but Nixpkg's bootstrap-tools currently starts at gcc 8.3

Yeah this may be a minor obstacle.  I don't know if our `stdenv` will bootstrap from `gcc4`.  You might have to do your own non-`stdenv`-based build of `gcc6`.

> will be reaching `bash>=4` and `gcc (any)` as that will allow construction of a custom `stdenv`

Hrm, that might be a bit optimistic.  Our `stdenv` assumes quite a bit from the `boostrapFiles`, including things like `binutils` (we need quite a bit of it), `patchelf` and `perl`.
