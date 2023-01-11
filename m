From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 11 Jan 2023 18:30:41 +0000
Message-ID: <209870.c1379315382@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1379315382
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was testing with `nix build gcc`, which works, but `nix build stdenv` fails with a reference to the bootstrap-files.  Just a moment...

Edit: when I removed the hack that links the final `gcc` against a special static build of `lib{mpfr,mpc,gmp,isl}`, it wound up using versions of those libraries built by the *bootstrapTools compiler*, which uses the bootstrapTools' `libstdc++`.  The fix is to build those with the first build of `nixpkgs-gcc`.  I'm testing that now.

Edit: fixed at baa0bde831cddc0504f3c55f28a4640300779a26.
