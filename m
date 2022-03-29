From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frequent `Killed: 9` with rust on M1 Mac
Date: Tue, 29 Mar 2022 17:04:37 +0000
Message-ID: <162795.c1082139328@nixpkgs.nixlore.dev>
In-Reply-To: <162795@nixpkgs.nixlore.dev>
References: <162795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162795#issuecomment-1082139328
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it works *outside* of nix now (`crashme.sh` runs without crashing), likely since it's using 1.59, but still crashes in nix-shell, likely because it's still at 1.58.1 there. ¯\\\_(ツ)_/¯

```console
$ rustc --version
rustc 1.59.0 (9d1b2106e 2022-02-23)
$ nix-shell --pure

[nix-shell:~/git/killed-9-example]$ rustc --version
rustc 1.58.1

[nix-shell:~/git/killed-9-example]$ cat rust-toolchain.toml
[toolchain]
# channel = "1.58.1"
channel = "stable"

[nix-shell:~/git/killed-9-example]$ ./crashme.sh
Updated 1 path from the index
   Compiling killed-9-example v0.1.0 (/Users/n8henrie/git/killed-9-example)
    Finished dev [unoptimized + debuginfo] target(s) in 0.32s
     Running `target/debug/killed-9-example`
Hello, world!
   Compiling killed-9-example v0.1.0 (/Users/n8henrie/git/killed-9-example)
    Finished dev [unoptimized + debuginfo] target(s) in 0.15s
     Running `target/debug/killed-9-example`
./crashme.sh: line 10: 75979 Killed: 9               cargo run
```

Some seemingly related issues:

- https://github.com/rust-lang/cargo/issues/10060
- https://github.com/rust-lang/rust/issues/91541

I suppose I should still close, with the only pending issue being to wait for nixpkgs-unstable to update to 1.59.0?
