From: "wildsebastian" <wildsebastian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cctools ld segfaults when linking haskellPackages.Agda (2.6.2 only?)
Date: Sun, 22 Jan 2023 10:53:58 +0000
Message-ID: <149692.c1399453222@nixpkgs.nixlore.dev>
In-Reply-To: <149692@nixpkgs.nixlore.dev>
References: <149692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149692#issuecomment-1399453222
X-GitHub-Login: wildsebastian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I played around with this a little bit more and I have some more information. I am missing a few links there to get the full picture out of this.
On a side note, the `-foptimise-heavily` flag sets these two ghc flags: `-fexpose-all-unfoldings` and `-fspecialise-aggressively`. One by itself works, using both causes `ld` to segfault.
More interestingly, when I use `/usr/bin/ld` it works. I tried this by modifying `clang-wrapper-11.1.0/bin/ld` in my nix store.
It segfaults, when `cctools-binutils-darwin-973.0.1/bin/ld` is used, which is a symlink to `cctools-port-973.0.1/bin/ld`.
I had a look at both executables with `file` and there are two differences in the flags.
`/usr/bin/ld`: flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|PIE>
`cctools-port-973.0.1/bin/ld`: flags:<NOUNDEFS|DYLDLINK|TWOLEVEL|WEAK_DEFINES|BINDS_TO_WEAK|PIE>
Currently my guess is a bug in https://github.com/tpoechtrager/cctools-port. Does anyone have a suggestion, where it would make sense to dig deeper?

(Sorry for some information that might be obvious to more experienced contributors/users, but this is part of my notes and I do not know about all the implementation detail)
