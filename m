From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frequent `Killed: 9` with rust on M1 Mac
Date: Tue, 29 Mar 2022 05:03:21 +0000
Message-ID: <162795.c1081406101@nixpkgs.nixlore.dev>
In-Reply-To: <162795@nixpkgs.nixlore.dev>
References: <162795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162795#issuecomment-1081406101
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the problem on recent `master` (f5054121cb287317c4ca8c409ef9c68f36658013), but not in a way that makes it easy to debug.
```
[nix-shell:~/src/killed-9-example]$ i=0; while /run/current-system/sw/bin/git checkout src/main.rs && sed -i "s/world/$((i++))/" src/main.rs && cargo run; do :; done

[... snip runs 0 to 467 ...]

Updated 1 path from the index
   Compiling killed-9-example v0.1.0 (/Users/lorne/src/killed-9-example)
    Finished dev [unoptimized + debuginfo] target(s) in 0.17s
     Running `target/debug/killed-9-example`
Hello, 468!
Updated 1 path from the index
   Compiling killed-9-example v0.1.0 (/Users/lorne/src/killed-9-example)
    Finished dev [unoptimized + debuginfo] target(s) in 0.16s
     Running `target/debug/killed-9-example`
Killed: 9
```
But this only seems to be a transient error, and the resulting binary is valid if I try to run it again:
```
[nix-shell:~/src/killed-9-example]$ target/debug/killed-9-example
Hello, 469!
```
There's also been a case where the result cached on hydra is persistently invalid, but succeeds after rebuilding. Maybe it's unrelated to my reproduction. In the case where it's easily reproducible, is the resulting binary properly ad-hoc signed?
```
❯ nix build github:NixOs/nixpkgs/nixos-21.11#cargo-c && ./result/bin/cargo-cbuild
zsh: killed     ./result/bin/cargo-cbuild
❯ codesign -vv ./result/bin/cargo-cbuild
./result/bin/cargo-cbuild: invalid signature (code or signature have been modified)
In architecture: arm64
```
```
❯ codesign -vv target/debug/killed-9-example
target/debug/killed-9-example: valid on disk
```
Versions
```
❯ nix --version
nix (Nix) 2.7.0

❯ sw_vers
ProductName:	macOS
ProductVersion:	12.3
BuildVersion:	21E230

❯ nix-daemon --version
nix-daemon (Nix) 2.7.0
```
