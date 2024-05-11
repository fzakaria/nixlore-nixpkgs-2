From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 02:07:28 +0000
Message-ID: <143820.c2105454663@nixpkgs.nixlore.dev>
In-Reply-To: <143820@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#issuecomment-2105454663
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some interesting links I have found while looking into this:
- Failed attempt by ocaml to make a jobserver implementation: https://github.com/ocaml/dune/pull/4331 https://github.com/ocaml/opam/wiki/Spec-for-GNU-make-jobserver-support#extended-jobserver
- Kernel devs break the make jobserver with pipe changes https://lwn.net/Articles/864947/
- Ninja not merging a jobserver
  - Ninja PR that is, [according to Fuchsia devs, Busted Architecturally](https://github.com/ninja-build/ninja/issues/1139#issuecomment-1969156291), here: https://github.com/ninja-build/ninja/pull/1140
  - Fuchsia jobserver work in a fork, but I think it is not done? I can go poke someone and find that out: https://fuchsia-review.googlesource.com/q/jobserver-support
- edit: oh lol it is a thundering herd in the kernel too!! wow incredible. this protocol is severely bad, and i really don't think we should encourage it? https://lore.kernel.org/lkml/CAHk-=wjeG0q1vgzu4iJhW5juPkTsjTYmiqiMUYAebWW+0bam6w@mail.gmail.com/
- see also the post about the way that make was making broken use of syscalls in a way that seems *almost alarmingly* like the timing issue I mentioned above https://lore.kernel.org/lkml/CAHk-=wgkxNmK1pGfDaA5PqsPYpZO9tL-a4R4mpY-UhSX4f-RFg@mail.gmail.com/

The way that Make does jobserver things seems *really* fragile in its use of syscall semantics, which is somewhat scary as the prospective implementers of such semantics. I would almost be interested in fixing the client software to use a less fragile and more featureful protocol.
