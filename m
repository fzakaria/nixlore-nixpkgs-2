From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: label the ephemeral coreutils-stage4 package"
Date: Sun, 03 Jul 2022 17:21:58 +0000
Message-ID: <179961.c1173139734@nixpkgs.nixlore.dev>
In-Reply-To: <179961@nixpkgs.nixlore.dev>
References: <179961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179961#issuecomment-1173139734
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case anybody is wondering, here is the full story on what happened here.

While working through the stdenv bootstrapping process in order to make the powerpc64le bootstrap finish, I discovered that there were five packages which were getting built twice (once during the bootstrap phases and then again as part of all-packages.nix):

  gmp mpfr mpc isl coreutils

It was extremely frustrating to always have *two* of each of these in the output of `nix-tree` and `nix-store -q --requisites`!  I was constantly getting mixed up about which "gmp" was the special bootstrap-gmp and which was the "real" gmp.  So I wrote two commits:

```
02630180fad510ee877fa51112b7c7b230ef2f13 stdenv: add -stageX markers to gmp, mpfr, libmpc, and isl
23ea8b35dacd9152c9e0e21577d5afe3e39b6255 stdenv: label the ephemeral coreutils-stage4 package
```

This was extremely helpful to me and got rid of all the confusion.  I included these commits in PR #169378 so others could benefit from the reduced confusion as well.

The double-rebuilding of `gmp`, `mpfr`, `libmpc`, and `isl` is due to the deliberate design of stdenv.  The `*-stageX` versions are compiled statically, in order to prevent `stdenv.cc` from having references to `bootstrap-files`.

**The double-rebuilding of `coreutils`, however, was *not* caused by stdenv.  It was not even caused by anything in nixpkgs.  It was caused by one of my own site-specific overlays.**   I did not realize this.  So I was "fixing" a problem caused by a commit that only I was using! The "fix" worked great for me -- one of my `coreutils` builds had `pname="coreutils-stage4"`, and the other one had `pname="coreutils"`.

Unfortunately for everybody else who didn't have my site-specific problem in the first place, the "fix" simply renamed their one-and-only copy of `coreutils` to `coreutils-stage4`.

The site-specific overlay I have that was causing a double-build of `coreutils` was a `(self: super: ...)` function where the `...` body of the function incorrectly used `super` rather than `self`.
