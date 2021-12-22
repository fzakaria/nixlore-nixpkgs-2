From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: 1.56.1 -> 1.57.0
Date: Wed, 22 Dec 2021 09:57:08 +0000
Message-ID: <148358.c999441892@nixpkgs.nixlore.dev>
In-Reply-To: <148358@nixpkgs.nixlore.dev>
References: <148358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148358#issuecomment-999441892
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cargo-geiger` fails on `staging` and `staging-next` after f56f3f7dccb39d31bee9c8f6abb4b225a2b6cd9b `rustc: 1.56.1 -> 1.57.0`:

```
$ nix build -f. cargo-geiger -L
...
cargo-geiger> note: the lint level is defined here
cargo-geiger>    --> cargo-geiger/src/main.rs:5:11
cargo-geiger>     |
cargo-geiger> 5   | #![forbid(warnings)]
cargo-geiger>     |           ^^^^^^^^
cargo-geiger>     = note: `#[forbid(dead_code)]` implied by `#[forbid(warnings)]`
cargo-geiger> error: field is never read: `message`
cargo-geiger>    --> cargo-geiger/src/main.rs:168:5
cargo-geiger>     |
cargo-geiger> 168 |     message: String,
cargo-geiger>     |     ^^^^^^^^^^^^^^^
```
