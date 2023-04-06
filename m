From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 06 Apr 2023 21:05:02 +0000
Message-ID: <223664.c1499630358@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1499630358
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you understand the purpose of this PR exactly right![^1]
A few comments on the surrounding context:

- I think libcxx is the name for clang's standard c++ library, while libstdc++ is the library that comes with gcc? Both correspond to the `-stdlib` compiler option
- It may be only a coincidence that `gcc` has a `lib` output. I think `clang` doesn't, but there's a separate `libcxx` derivation for clang's c++ stdlib

> Btw, given a Standard Environment, say backendStdenv, how does one access the appropriate libcxx Library? I understand that backendStdenv.cc.cc.lib is Not The Way...

Ideally, we don't have to access it. I still do not know of a good way to access it through Nix. Mind that some stdenv's do not come with a c++ standard library at all. We could try and provide a passthru, but we'd be diverging from the rest of nixpkgs

[^1]: let's pause and enjoy the moment, these don't happen too often in a PhD
