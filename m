From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frequent `Killed: 9` with rust on M1 Mac
Date: Tue, 08 Mar 2022 14:10:02 +0000
Message-ID: <162795.c1061818103@nixpkgs.nixlore.dev>
In-Reply-To: <162795@nixpkgs.nixlore.dev>
References: <162795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162795#issuecomment-1061818103
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Prior to your edit:

> Could this not be a bug of the library rather than rustc/cargo? You could try to attach lldb and report the backtrace to the crate author.

There are no external libraries or dependencies in the updated examples I've posted above.

Post edit:

> It does not look like it was cargo that was killed, but the program. You could try to attach lldb and report the backtrace to the crate author.

This is the default "hello world" provided by `cargo new` -- there is no crate author to report to.
```console
$ ls -A
shell.nix
$ \cat shell.nix
{ pkgs ? import <nixpkgs> { } }:
with pkgs;
pkgs.mkShell {
  nativeBuildInputs = [
    cargo
    cargo-edit
    libiconv
    openssl
    pkg-config
    rust-analyzer
    rustup
    rustfmt
    darwin.apple_sdk.frameworks.Security
  ];
}
$ nix-shell --pure
[nix-shell:]$ cargo new foo
     Created binary (application) `foo` package
[nix-shell:]$ cd foo
[nix-shell:foo]$ cargo run
   Compiling foo v0.1.0 (foo)
    Finished dev [unoptimized + debuginfo] target(s) in 1.01s
     Running `target/debug/foo`
Hello, world!
[nix-shell:foo]$ sed -i 's/world/you/' src/main.rs
[nix-shell:foo]$ cargo run
   Compiling foo v0.1.0 (foo)
    Finished dev [unoptimized + debuginfo] target(s) in 0.19s
     Running `target/debug/foo`
Killed: 9
```
