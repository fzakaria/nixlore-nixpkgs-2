From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Tue, 17 Jan 2023 12:52:03 +0000
Message-ID: <200788.c1385379577@nixpkgs.nixlore.dev>
In-Reply-To: <200788@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#issuecomment-1385379577
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aah, yet another go2rust migration ^^

for me, the go-turbo checkPhase i failing with `Timed out waiting for filesystem event`
quickfix in preCheck: `rm -v internal/filewatcher/filewatcher_test.go`

`HOME=$(mktemp -d)` is non-deterministic, should be `HOME=/tmp` or so

> Does anyone know how to use beta/nightly in nixpkgs?

not at all, it seems : /

https://nixos.wiki/wiki/Rust

> nixpkgs only maintains a single version of the Rust stable toolchain

see also
https://discourse.nixos.org/t/nixpkgs-rustplatform-and-nightly/22870
https://ryantm.github.io/nixpkgs/languages-frameworks/rust/

edit:
but looking at
https://github.com/vercel/turbo/blob/main/crates/turbo-tasks/src/no_move_vec.rs
this seems redundant, as the first enum value is always zero (?)
```rs
enum COption<T> {
    None = 0,
//         ^ disallowed custom discriminant
    Some(T),
}
```
https://doc.rust-lang.org/reference/items/enumerations.html
https://rust-lang.github.io/rfcs/2363-arbitrary-enum-discriminant.html

... and arbitrary_enum_discriminant is only useful in cases like
```rs
enum Foo {
    Bar,            // 0
    Baz = 123,      // 123
    Quux,           // 124
}
```
... but turbo requires more unstable features
```
   Compiling dotenvy v0.15.6
error[E0554]: `#![feature]` may not be used on the stable release channel
 --> /build/turbo-1.7.0-vendor.tar.gz/include_dir_macros/src/lib.rs:4:42
  |
4 | #![cfg_attr(feature = "nightly", feature(track_path, proc_macro_tracked_env))]
  |                                          ^^^^^^^^^^

error[E0554]: `#![feature]` may not be used on the stable release channel
 --> /build/turbo-1.7.0-vendor.tar.gz/include_dir_macros/src/lib.rs:4:54
  |
4 | #![cfg_attr(feature = "nightly", feature(track_path, proc_macro_tracked_env))]
  |                                                      ^^^^^^^^^^^^^^^^^^^^^^
```
