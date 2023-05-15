From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Mon, 15 May 2023 08:44:01 +0000
Message-ID: <231960.c1547436660@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1547436660
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It sounds like this flavor business is really part of `argv[0]`. Or should be.

`argv[0]` is indeed the other mechanism `lld` provides for [specifying the linker flavor](https://github.com/llvm/llvm-project/blob/794b58b467de9989fa68b7d23792512e2d338e7c/lld/tools/lld/lld.cpp#L65-L72).

> Can't you folks just make four different `lld-${flavor}` wrappers for the four approved flavors?

We went down this route first but my understanding is that `rustc` makes this a little more annoying to use; i.e. you have to specify `-C linker` and `-C linker-flavor` because (AIUI) there's no way to nudge `rustc` into using `lld-link` via `-C linker-flavor` (as mentioned in the [docs Alyssa linked](https://doc.rust-lang.org/nightly/rustc/codegen-options/index.html#linker-flavor)).
