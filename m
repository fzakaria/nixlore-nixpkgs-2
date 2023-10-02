From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-expand: 1.0.71 -> 1.0.72
Date: Mon, 02 Oct 2023 17:58:47 +0000
Message-ID: <258601.c1743490087@nixpkgs.nixlore.dev>
In-Reply-To: <258601@nixpkgs.nixlore.dev>
References: <258601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258601#issuecomment-1743490087
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 258601` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- cargo-expand
```
❯ cargo-expand expand
    Checking src v0.1.0 (/home/ces/.cache/nixpkgs-review/pr-258601/src)
    Finished dev [unoptimized + debuginfo] target(s) in 0.24s

#![feature(prelude_import)]
#[prelude_import]
use std::prelude::rust_2021::*;
#[macro_use]
extern crate std;
struct S;
#[automatically_derived]
impl ::core::fmt::Debug for S {
    fn fmt(&self, f: &mut ::core::fmt::Formatter) -> ::core::fmt::Result {
        ::core::fmt::Formatter::write_str(f, "S")
    }
}
fn main() {
    {
        ::std::io::_print(format_args!("{0:?}\n", S));
    };
}

```
