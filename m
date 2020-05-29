From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nanopb: init at 0.4.1
Date: Fri, 29 May 2020 16:39:27 +0000
Message-ID: <89070.c636070479@nixpkgs.nixlore.dev>
In-Reply-To: <89070@nixpkgs.nixlore.dev>
References: <89070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89070#issuecomment-636070479
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > interesting way to create tests... not sure if i love or hate it :)
> >
> >
> > Would you like to discuss your concerns? It'd be great to get this merged soon.
>
> I would split-off the test part of this PR. Using `passthru.tests` is an interesting idea. However I would like to discuss if we should separate nixosTests from other test derivations. If you break change into two commits, I would cherry-pick one of them two masters.

This isn't the first package to do so:
- [Bazel](https://github.com/NixOS/nixpkgs/blob/19aac2413ae2810a47850f165a592cbe0d06f744/pkgs/development/tools/build-managers/bazel/bazel_3/default.nix#L192)
- [Phoronix test suite](https://github.com/NixOS/nixpkgs/blob/19aac2413ae2810a47850f165a592cbe0d06f744/pkgs/tools/misc/phoronix-test-suite/default.nix#L22-L24)
- [Jasmin](https://github.com/NixOS/nixpkgs/blob/19aac2413ae2810a47850f165a592cbe0d06f744/pkgs/development/compilers/jasmin/default.nix#L31-L33) <-- This is what I replicated in this PR.

Among others in `git grep passthru.tests -- pkgs/**/default.nix`

Also, ofborg has native support for `{pkg}.tests` now and it always tries to build `{pkg}` and `{pkg}.tests`. For instance, the [checks for this PR](https://github.com/NixOS/nixpkgs/pull/89070/checks?check_run_id=715343347).
