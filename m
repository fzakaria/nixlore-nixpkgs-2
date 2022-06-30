From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stdenv: make stage3.{gmp,mpfr,mpc,isl} do what the comment says
Date: Thu, 30 Jun 2022 01:36:24 +0000
Message-ID: <169378.c1170656251@nixpkgs.nixlore.dev>
In-Reply-To: <169378@nixpkgs.nixlore.dev>
References: <169378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169378#issuecomment-1170656251
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll try the `nuke-refs` approach once my build gets caught up, might not be until tomorrow.

I don't think ca-refs helps here because this PR will *not* leave `${stdenv.cc}` bit-for-bit exactly the same as before the PR.  So the outpaths of `${stdenv.cc}`, and therefore of `stdenv`, and anything with a reference to it, will change even with `ca-refs`.

A `nuke-refs` that operates on a `nar` piped to standard input would be the right tool here.  I might write one.  I can see how being able to prove that a PR changes nothing but outpaths would improve mergeability of PRs that change things deep within stdenv.
