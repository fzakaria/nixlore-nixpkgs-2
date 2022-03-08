From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frequent `Killed: 9` with rust on M1 Mac
Date: Tue, 08 Mar 2022 14:12:35 +0000
Message-ID: <162795.c1061820525@nixpkgs.nixlore.dev>
In-Reply-To: <162795@nixpkgs.nixlore.dev>
References: <162795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162795#issuecomment-1061820525
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I don't see this behavior outside of `nix-shell`:

```console
$ cargo new foo
     Created binary (application) `foo` package
$ cd foo/
$ cargo run
   Compiling foo v0.1.0 (foo)
    Finished dev [unoptimized + debuginfo] target(s) in 0.74s
     Running `target/debug/foo`
Hello, world!
$ sed -i 's/world/you/' src/main.rs
$ cargo run
   Compiling foo v0.1.0 (foo)
    Finished dev [unoptimized + debuginfo] target(s) in 0.10s
     Running `target/debug/foo`
Hello, you!
```
