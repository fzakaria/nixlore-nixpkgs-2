From: "L0g4n" <L0g4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix on Ubuntu: Rust uses wrong GLIBC.
Date: Thu, 17 Feb 2022 10:34:55 +0000
Message-ID: <156739.c1042803492@nixpkgs.nixlore.dev>
In-Reply-To: <156739@nixpkgs.nixlore.dev>
References: <156739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156739#issuecomment-1042803492
X-GitHub-Login: L0g4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you mean whether `cargo` and `rustc` orginate both from nix. Yes, I do not have it installed in any other way.
```bash
$ which cargo
/home/yk/.nix-profile/bin/cargo
$ which rustc
/home/yk/.nix-profile/bin/rustc
```

**Edit**: 
Here's the precise error message I get when I build something on my system. It uses the libc from nixpkgs which is 2.33 and thus one minor version too low.
```bash
error: /nix/store/4s21k8k7p1mfik0b33r2spq5hq7774k1-glibc-2.33-108/lib/libc.so.6: version `GLIBC_2.34' not found (required by /home/yk/rust-artifacts/debug/deps/libproc_macro_error_attr-c47f23f2c689374f.so)
   --> /home/yk/.cargo/registry/src/github.com-1ecc6299db9ec823/proc-macro-error-1.0.4/src/lib.rs:284:9
    |
284 | pub use proc_macro_error_attr::proc_macro_error;
    |         ^^^^^^^^^^^^^^^^^^^^^

error: could not compile `proc-macro-error` due to previous error
warning: build failed, waiting for other jobs to finish...
error: build failed
```
