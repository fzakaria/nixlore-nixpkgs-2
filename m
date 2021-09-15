From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clangStdenv does not strip on Linux
Date: Wed, 15 Sep 2021 23:23:46 +0000
Message-ID: <138013.c920457602@nixpkgs.nixlore.dev>
In-Reply-To: <138013@nixpkgs.nixlore.dev>
References: <138013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138013#issuecomment-920457602
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With what we have at the moment, I can only think of hacky workarounds like checking if `$CC` ends in `clang`. However such an approach (and even checking `stdenv.cc.isGNU`) is actually incorrect: `bintools` and `cc` don't have to be matched, e. g. `clang` with `bfd` as linker and GNU bintools is quite common actually.

Looking at prior art in nixpkgs, I'm quite convinced that the cleanest solution for now would be to bite the bullet and extend `bintools-wrapper` to also wrap `strip`. In fact, we already seem to have a strip wrapper for darwin.
