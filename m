From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv/darwin: assemble full clang toolchain
Date: Mon, 03 Aug 2020 09:27:56 +0000
Message-ID: <94427.c667915381@nixpkgs.nixlore.dev>
In-Reply-To: <94427@nixpkgs.nixlore.dev>
References: <94427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94427#issuecomment-667915381
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current state of this now is able to build `perlPackages.LocaleGettext` from an updated bootstrap tools. I put together a [simple analysis](https://github.com/thefloweringash/analyse-stdenv) for the structure of the stdenv and verified that this doesn't not change the structure in any interesting way. Since `llvmPackages_7.compiler-rt` depends on llvm, it is delayed until the same stage as the first llvm rebuild by copying it up from bootstrap tools until then.

The only remaining mystery is if `libcxxabi` is required. Including it in the same way as the main clang expression causes `libcxx` to reference two different `libcxxabi` packages.
