From: "akscram" <akscram@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc 1.55.0 intermittently crashes with SIGABRT while compiling the bitfield crate on macOs Monterey
Date: Mon, 08 Nov 2021 11:27:41 +0000
Message-ID: <144704.c963059115@nixpkgs.nixlore.dev>
In-Reply-To: <144704@nixpkgs.nixlore.dev>
References: <144704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144704#issuecomment-963059115
X-GitHub-Login: akscram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @lilyball! SIGABRT is raised by the `rustc` process itself (see details in the first comment):

```console
ash@cube ~/git/rust-bitfield % rustc --crate-name bitfield src/lib.rs --error-format=json --json=diagnostic-rendered-ansi --crate-type lib --emit=dep-info,metadata,link -C embed-bitcode=no -C split-debuginfo=unpacked -C debuginfo=2 -C metadata=c7b624d34760ee7b -C extra-filename=-c7b624d34760ee7b --out-dir /Users/ash/git/rust-bitfield/target/debug/deps -C incremental=/Users/ash/git/rust-bitfield/target/debug/incremental -L dependency=/Users/ash/git/rust-bitfield/target/debug/deps
rustc(1325,0x700005789000) malloc: *** error for object 0x600002b4ce00: pointer being realloc'd was not allocated
rustc(1325,0x700005789000) malloc: *** set a breakpoint in malloc_error_break to debug
zsh: abort      rustc --crate-name bitfield src/lib.rs --error-format=json  --crate-type lib
```
