From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Mon, 24 Jul 2023 05:13:39 +0000
Message-ID: <231960.c1647221455@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1647221455
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, even if we do this and this works for the ld-wrapper, I am not exactly sure this will work for Rust bootstrap.

It seems like you're moving the goalposts a bit here.  The stated motivation for this PR is to get `ld-wrapper` to handle and pass the `-flavor` argument in spite of its bizarre and weird property of changing the parsing (and lexing!) of all subsequent flags.

I suggested [a simple and straightforward way to accomplish this](https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1633216984), which would impose no ongoing maintenance burden on the rest of Nixpkgs.

You've posted about how you're struggling with getting Rust to bootstrap itself for a COFF target.  I don't doubt that's difficult, but I think it's a bit unreasonable to use that as a justification for pushing this workaround all the way down into `ld-wrapper` (which, by the way, triggers a full `stdenv` build anytime you touch it).

Compilers' built-in bootstrapping routines are often inflexible; we moved away from using `gcc`'s for this reason.  You may need to apply some small patches to Rust's bootstrap routine if you're committed to letting it (instead of Nix) drive the bootstrap.  Don't limit yourselves to "the knobs" you see in front of you!

> I will have to hack platform-specifics inside the rustc.nix derivation to build a modified linker with ld.lld, it seems undesirable because the domain knowledge should not really end there I believe.

`rustc.nix` might not be the ideal place for this goal-specific hack, but `ld-wrapper` is certainly even less ideal!

I have some advice specific to your problem which I've [posted](https://github.com/NixOS/nixpkgs/pull/231951#issuecomment-1647213810) over in #231951.

Let's try to keep this PR on track as dealing with `ld-wrapper` in a general way.
