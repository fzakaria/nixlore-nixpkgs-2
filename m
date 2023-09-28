From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.xxx with Rust requires to recompile rustc
Date: Thu, 28 Sep 2023 16:10:50 +0000
Message-ID: <207435.c1739627465@nixpkgs.nixlore.dev>
In-Reply-To: <207435@nixpkgs.nixlore.dev>
References: <207435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207435#issuecomment-1739627465
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On master:

```
$ git checkout nixos/master

$ nix build -f . pkgsStatic.buildPackages.rustc
fetching rustc-1.72.0
building x86_64-unknown-linux-musl-rustc-1.72.0
[...]
Building bootstrap
Building crtbegin.o and crtend.o for x86_64-unknown-linux-musl
Building libunwind.a for x86_64-unknown-linux-musl
Building stage1 library artifacts {std} (x86_64-unknown-linux-gnu -> x86_64-unknown-linux-musl)
buildPhase completed in **45 seconds**

$
```

On the other hand, when I revert https://github.com/NixOS/nixpkgs/pull/176694:
```
$ git checkout nixos/master
$ git revert --no-g 9ee10432a4b7

$ nix build -f . pkgsStatic.buildPackages.rustc
fetching rustc-bootstrap-1.71.1
building x86_64-unknown-linux-musl-rustc-1.72.0
[...]
Building bootstrap
Building stage0 library artifacts (x86_64-unknown-linux-gnu)
Building compiler artifacts (stage0 -> stage1, x86_64-unknown-linux-gnu)
Building stage1 library artifacts (x86_64-unknown-linux-gnu)
Building compiler artifacts (stage1 -> stage2, x86_64-unknown-linux-gnu)
Building crtbegin.o and crtend.o for x86_64-unknown-linux-musl
Building libunwind.a for x86_64-unknown-linux-musl
Building stage2 library artifacts (x86_64-unknown-linux-gnu -> x86_64-unknown-linux-musl)
Building stage2 tool rust-analyzer-proc-macro-srv (x86_64-unknown-linux-gnu)
Building tool rustdoc (stage1 -> stage2, x86_64-unknown-linux-gnu)
Building bootstrap
Building stage0 tool unstable-book-gen (x86_64-unknown-linux-gnu)
Building stage0 tool rustbook (x86_64-unknown-linux-gnu)
Building stage0 library artifacts (x86_64-unknown-linux-gnu)
Building compiler artifacts (stage0 -> stage1, x86_64-unknown-linux-gnu)
Building stage1 library artifacts (x86_64-unknown-linux-gnu)
Building compiler artifacts (stage1 -> stage2, x86_64-unknown-linux-gnu)
Building tool rustdoc (stage1 -> stage2, x86_64-unknown-linux-gnu)
Building tool error_index_generator (stage1 -> stage2, x86_64-unknown-linux-gnu)
Building stage0 tool lint-docs (x86_64-unknown-linux-gnu)
buildPhase completed in **5 minutes 20 seconds**


$
```

I'm of course interested in optimizing it further, by sharing all the small rust programs that bootstrap.py builds (like `bootstrap`), but the major improvement to be had is already done
