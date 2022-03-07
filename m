From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frequent `Killed: 9` with rust on M1 Mac
Date: Mon, 07 Mar 2022 18:52:46 +0000
Message-ID: <162795.c1061017959@nixpkgs.nixlore.dev>
In-Reply-To: <162795@nixpkgs.nixlore.dev>
References: <162795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162795#issuecomment-1061017959
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought it might be related to my editor interacting with rust-analyzer somehow, but it looks like that's not the case:

```console
$ nix-shell --pure
[nix-shell:~/git/killed-9-example]$ cat src/main.rs
fn main() {
    println!("Hello, world!");
}
[nix-shell:~/git/killed-9-example]$ cargo run
    Finished dev [unoptimized + debuginfo] target(s) in 0.00s
     Running `target/debug/killed-9-example`
Hello, world!

[nix-shell:~/git/killed-9-example]$ sed -i 's/world/you/' src/main.rs

[nix-shell:~/git/killed-9-example]$ cat src/main.rs
fn main() {
    println!("Hello, you!");
}

[nix-shell:~/git/killed-9-example]$ cargo run
   Compiling killed-9-example v0.1.0 (/Users/n8henrie/git/killed-9-example)
    Finished dev [unoptimized + debuginfo] target(s) in 0.16s
     Running `target/debug/killed-9-example`
Killed: 9
```

> Can you replace rustc with rustup and still reproduce the issue

Yes:

Before:
```console
[nix-shell:~/git/killed-9-example]$ rustc --version
rustc 1.58.1
```

After:
```console
$ sed -i 's/rustc/rustup/' shell.nix
$ echo '1.58.1' > rust-toolchain
$ nix-shell --pure
[nix-shell:~/git/killed-9-example]$ rustc --version
rustc 1.58.1 (db9d1b20b 2022-01-20)

[nix-shell:~/git/killed-9-example]$ cargo run
   Compiling killed-9-example v0.1.0 (/Users/n8henrie/git/killed-9-example)
    Finished dev [unoptimized + debuginfo] target(s) in 0.85s
     Running `target/debug/killed-9-example`
Hello, you!

[nix-shell:~/git/killed-9-example]$ sed -i 's/you/world/' src/main.rs

[nix-shell:~/git/killed-9-example]$ cat src/main.rs
fn main() {
    println!("Hello, world!");
}

[nix-shell:~/git/killed-9-example]$ cargo run
   Compiling killed-9-example v0.1.0 (/Users/n8henrie/git/killed-9-example)
    Finished dev [unoptimized + debuginfo] target(s) in 0.21s
     Running `target/debug/killed-9-example`
Killed: 9
```
