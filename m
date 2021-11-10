From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termscp: fix darwin build
Date: Wed, 10 Nov 2021 01:14:05 +0000
Message-ID: <145087.c964690290@nixpkgs.nixlore.dev>
In-Reply-To: <145087@nixpkgs.nixlore.dev>
References: <145087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145087#issuecomment-964690290
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, this seems to be failing for me, but it seems has the same root cause of the inconsistent crash in https://github.com/NixOS/nixpkgs/issues/144704 & https://github.com/NixOS/nixpkgs/issues/140369.

```
       > error: could not compile `crossterm`
       >
       > Caused by:
       >   process didn't exit successfully: `rustc --crate-name crossterm --edition=2018 /private/tmp/nix-build-termscp-0.7.0.drv-0/termscp-0.7.0-vendor.tar.gz/crossterm/src/lib.rs --error-format=json --json=diagnostic-rendered-ansi,artifacts --crate-type lib --emit=dep-info,metadata,link -C opt-level=3 -C embed-bitcode=no --cfg 'feature="default"' -C metadata=f3d60128acb7d5d3 -C extra-filename=-f3d60128acb7d5d3 --out-dir /private/tmp/nix-build-termscp-0.7.0.drv-0/source/target/x86_64-apple-darwin/release/deps --target x86_64-apple-darwin -C linker=/nix/store/mc3wc45mhv836fs8dnjw4rfm7pj7gljl-clang-wrapper-7.1.0/bin/cc -L dependency=/private/tmp/nix-build-termscp-0.7.0.drv-0/source/target/x86_64-apple-darwin/release/deps -L dependency=/private/tmp/nix-build-termscp-0.7.0.drv-0/source/target/release/deps --extern bitflags=/private/tmp/nix-build-termscp-0.7.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libbitflags-016fdbe18bab171f.rmeta --extern libc=/private/tmp/nix-build-termscp-0.7.0.drv-0/source/target/x86_64-apple-darwin/release/deps/liblibc-9b4ffb0f1918eb8d.rmeta --extern mio=/private/tmp/nix-build-termscp-0.7.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libmio-f57b7e1bc9ddf42c.rmeta --extern parking_lot=/private/tmp/nix-build-termscp-0.7.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libparking_lot-5ecb99a6873aa405.rmeta --extern signal_hook=/private/tmp/nix-build-termscp-0.7.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libsignal_hook-243ae59f69f0a162.rmeta --extern signal_hook_mio=/private/tmp/nix-build-termscp-0.7.0.drv-0/source/target/x86_64-apple-darwin/release/deps/libsignal_hook_mio-cd207b722b07879e.rmeta --cap-lints allow` (signal: 6, SIGABRT: process abort signal)
       > warning: build failed, waiting for other jobs to finish...
       > error: build failed
```
