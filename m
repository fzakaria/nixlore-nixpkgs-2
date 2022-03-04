From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Frequent `Killed: 9` with rust on M1 Mac
Date: Fri, 04 Mar 2022 16:16:04 +0000
Message-ID: <162795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162795
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

I'm writing my first `shell.nix`:
```nix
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
    rustc
    rustfmt
    darwin.apple_sdk.frameworks.Security
  ];
}
```
It runs a (currently trivial) Rust script:
```rust
use rss::Channel;

async fn get_channel() -> anyhow::Result<Channel> {
    let ua = "killed-9-example";
    let client = reqwest::Client::builder().user_agent(ua).build()?;
    let content = client
        .get("https://n8henrie.com/feed.xml")
        .send()
        .await?
        .bytes()
        .await?;
    let channel = Channel::read_from(&content[..])?;
    Ok(channel)
}

#[tokio::main]
async fn main() -> anyhow::Result<()> {
    let result = get_channel().await?;
    for item in result.items() {
        for cat in &item.categories {
            println!("{:?}", cat)
        }
    }
    Ok(())
}
```
The code runs and works as expected. Sometimes. Unfortunately, I find that when I make a few trivial changes, `cargo run` results in `Killed: 9`. `cargo clean && cargo run` and it usually works again.

I made an example repo <https://github.com/n8henrie/killed-9-example> -- though it looks like an even more trivial example reproduces the bug (example below).

### Steps To Reproduce
Steps to reproduce the behavior:
```console
$ git clone https://github.com/n8henrie/killed-9-example
$ cd ./killed-9-example
$ nix-shell
$ cargo run
... it works ... 
$ nvim -u NONE src/main.rs 
... make a trivial change ... 
$ cargo run
   Compiling killed-9-example v0.1.0 (/private/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/tmp.jfRdy7s1HQ/killed-9-example)
    Finished dev [unoptimized + debuginfo] target(s) in 0.58s
     Running `target/debug/killed-9-example`
Killed: 9
$ cargo run
    Finished dev [unoptimized + debuginfo] target(s) in 0.03s
     Running `target/debug/killed-9-example`
Killed: 9
$ cargo clean
$ cargo run
... it works again ...
```
An even simpler example, with no Rust dependencies:
```console
$ cargo new simpletest
     Created binary (application) `simpletest` package
$ cd simpletest/
$ cat <<'EOF' > shell.nix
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
    rustc
    rustfmt
    darwin.apple_sdk.frameworks.Security
  ];
}
EOF
$ nix-shell
$ cargo run
   Compiling simpletest v0.1.0 (/private/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/tmp.n5qubIFyw2/simpletest)
    Finished dev [unoptimized + debuginfo] target(s) in 0.24s
     Running `target/debug/simpletest`
Hello, world!
$ nvim -u NONE src/main.rs
... trivial change, "hello world" -> "hello worlds"
$ cargo run
   Compiling simpletest v0.1.0 (/private/var/folders/kb/tw_lp_xd2_bbv0hqk4m0bvt80000gn/T/tmp.n5qubIFyw2/simpletest)
    Finished dev [unoptimized + debuginfo] target(s) in 0.14s
     Running `target/debug/simpletest`
Killed: 9
$ echo $?
137
```
### Expected behavior
A clear and concise description of what you expected to happen.

`cargo run` works without `Killed: 9`

### Screenshots
If applicable, add screenshots to help explain your problem.

I think the above examples should suffice

### Notify maintainers

@Mic92 @LnL7 @zowoq

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(n8henrie): `""`
 - channels(root): `"darwin, nixpkgs-22.05pre358510.d34f7085a90"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/162795
