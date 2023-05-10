From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: set NIX_COREFOUNDATION_RPATH via hook
Date: Wed, 10 May 2023 07:31:22 +0000
Message-ID: <230870.c1541494287@nixpkgs.nixlore.dev>
In-Reply-To: <230870@nixpkgs.nixlore.dev>
References: <230870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230870#issuecomment-1541494287
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m working on a bump of the Darwin stdenv to LLVM 15 in #229786. As part of that, I’m refactoring the build process and cleaning things up a bit. I made setting `NIX_COREFOUNDATION_RPATH` conditional based on the target platform. I am able to successfully `nix build .#pkgsCross.gnu64.hello` and run it on a Linux NixOS machine. Does that cover your use case?

Note that I’m not trying to step on the toes of any other PRs, but if the stdenv update results in other issues being resolved, I’d like to identify and address those.
