From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/adapters.nix: disable stackprotector hardening on 64-bit powerpc during static-only stages of stdenv bootstrap
Date: Tue, 19 Apr 2022 10:41:34 +0000
Message-ID: <168983.c1102490991@nixpkgs.nixlore.dev>
In-Reply-To: <168983@nixpkgs.nixlore.dev>
References: <168983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168983#issuecomment-1102490991
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, this is really hairy.  I'm still working on it but the more I learn the weirder it gets.

It all starts with the fact that one of the five stages of stdenv bootstrapping [compiles libgmp with `--enable-static --disable-shared`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/default.nix#L306).  That isn't a big deal.  However the resulting static library `libgmp.a` then gets linked into `coreutils`, which is *not* a statically-linked binary.  That kind of usage is not very commonplace or well-tested.

Anyways, when you use `-fstack-protector` to compile something, `gcc` emits a binary with a link dependency on `-lssp`.  If you're compiling a statically linked binary, it depends on `libssp_nonshared.a`.  If you're compiling a dynamically linked binary, it depends on `libssp.so`.

The problem comes up when you use statically-linked libraries (which want `libssp_nonshared.a`) in a dynamically linked binary (which will link with `libssp.so`).  Then you get missing symbols.

To top it all off, a lot of the details of the `stack-protector` are highly target-specific.  So, there might be some lucky reason why the situation above doesn't affect x86_64 and arm64.

I'll hack on this a bit more tomorrow, but I think the end result here is that I'm going to modify this PR to disable the guard on *all* platforms (remember, this only applies to the third of five stdenv bootstrapping stages -- the hardening is still applied to all the other stages and to the final nixpkgs) and include an explanation which amounts to "we're using statically linked libraries in a dynamic binary, this is unusual, and hardening does not get along with it".
