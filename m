From: "jsternberg" <jsternberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust toolchain can't build hello world crate on `aarch64-darwin`
Date: Fri, 21 Nov 2025 13:32:46 +0000
Message-ID: <206242.c3563053583@nixpkgs.nixlore.dev>
In-Reply-To: <206242@nixpkgs.nixlore.dev>
References: <206242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206242#issuecomment-3563053583
X-GitHub-Login: jsternberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also running into this on 1.89.

```
$ rustc --version
rustc 1.89.0 (29483883e 2025-08-04) (built from a source tarball)
$ cargo --version
cargo 1.89.0 (c24e10642 2025-06-23)
```

Happens while linking with `cc`.

```
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: ld: library not found for -liconv
          collect2: error: ld returned 1 exit status
error: could not compile `zstd-sys` (build script) due to 1 previous error
```
