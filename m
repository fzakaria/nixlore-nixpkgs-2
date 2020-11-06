From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust-analyzer build fails on latest master
Date: Fri, 06 Nov 2020 16:19:58 +0000
Message-ID: <103009.c723168066@nixpkgs.nixlore.dev>
In-Reply-To: <103009@nixpkgs.nixlore.dev>
References: <103009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103009#issuecomment-723168066
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust 1.47.0 moved sources of libraries (liballoc, libstd, etc) to a separated directory `library` https://github.com/rust-lang/rust/tree/1.47.0/library
And our `rustPlatform.rustcSrc` still extract `src` directory which contains only sources of rustc itself.

But `rust-analyzer` and other analyzing tools like `rls` and `racer` currently use `rustPlatform.rustcSrc` for sources of libraries.
I'm not sure if we should make `rustPlatform.rustcSrc` to extract `library` directory of the rustc tarball, cause it will be inconsistent with the attribute name `rustcSrc`.
Should be introduce something like `rustPlatform.rustLibSrc` for this usage?

EDIT: I think the name `rustLibSrc` is better than `rustcLibSrc`.
