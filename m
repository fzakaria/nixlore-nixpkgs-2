From: "pwaller" <pwaller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Fri, 13 Oct 2023 11:17:35 +0000
Message-ID: <258614.c1761345224@nixpkgs.nixlore.dev>
In-Reply-To: <258614@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#issuecomment-1761345224
X-GitHub-Login: pwaller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've successfully built rustc/cargo, updating `_16` => `_17` in `pkgs/development/compilers/rust/1_73.nix`. I've used that cargo to build nontrivial rust software succesfully.

This was with a rebase against staging @ 80ddbc41e6a0 (`CommitDate: Thu Oct 12 18:01:34 2023`) which required a trivial conflict resolution.

cc @RaitoBezarius
> - [x] Bumping packages that compiles with llvm16 to llvm17 (e.g. try Rust for starters)

So far as I see the only outstanding matter is the lldb build. Did I miss anything? Can I suggest that once that is fixed this PR could be promoted from draft and considered ready to merge.

Expand for `rustc --version --verbose`
```
$ rustc --version --verbose
rustc 1.73.0 (cc66ad468 2023-10-03) (built from a source tarball)
binary: rustc
commit-hash: cc66ad468955717ab92600c770da8c1601a4ff33
commit-date: 2023-10-03
host: x86_64-unknown-linux-gnu
release: 1.73.0
LLVM version: 17.0.2

$ cargo --version --verbose
cargo 1.73.0
release: 1.73.0
host: x86_64-unknown-linux-gnu
libgit2: 1.6.4 (sys:0.17.2 vendored)
libcurl: 8.3.0 (sys:0.4.65+curl-8.2.1 system ssl:OpenSSL/3.0.11)
os: NixOS 23.5.0 [64-bit]
```
