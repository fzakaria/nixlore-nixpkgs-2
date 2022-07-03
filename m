From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.examples: canonicalize MIPS triples
Date: Sun, 03 Jul 2022 20:58:58 +0000
Message-ID: <180022.c1173170578@nixpkgs.nixlore.dev>
In-Reply-To: <180022@nixpkgs.nixlore.dev>
References: <180022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180022#issuecomment-1173170578
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I don't think we're using LLVM triples in practice.

It's a bit more complicated than that. We generally follow autoconf (since Nix is using that), but deviate from it in practical behavior (#165836) as well as nomenclature/semantics. Additionally *in practice* we assume that the canonicalized nixpkgs `config` attribute is interpreted in the same way by autoconf as well as LLVM, as it ends up being passed to `clang` via `-target` for example.
