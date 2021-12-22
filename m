From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.56.1 -> 1.57.0
Date: Wed, 22 Dec 2021 10:00:40 +0000
Message-ID: <148358.c999444173@nixpkgs.nixlore.dev>
In-Reply-To: <148358@nixpkgs.nixlore.dev>
References: <148358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148358#issuecomment-999444173
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargo-spellcheck` fails on `staging` and `staging-next` after f56f3f7dccb39d31bee9c8f6abb4b225a2b6cd9b `rustc: 1.56.1 -> 1.57.0`:

```
$ nix build -f. cargo-spellcheck -L
...
cargo-spellcheck> note: the lint level is defined here
cargo-spellcheck>     --> src/main.rs:1:9
cargo-spellcheck>      |
cargo-spellcheck> 1    | #![deny(dead_code)]
cargo-spellcheck>      |         ^^^^^^^^^
cargo-spellcheck> error: field is never read: `extracted_span`
cargo-spellcheck>     --> src/documentation/tests.rs:1231:5
cargo-spellcheck>      |
cargo-spellcheck> 1231 |     extracted_span: Span,
cargo-spellcheck>      |     ^^^^^^^^^^^^^^^^^^^^
```
