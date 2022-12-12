From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rbspy 0.12.1 on darwin on 22.11
Date: Mon, 12 Dec 2022 04:47:30 +0000
Message-ID: <205715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205715
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build rbspy

### Build log
```
error: reference to packed field is unaligned
    --> ruby-structs/src/ruby_2_5_0.rs:2373:223
     |
2373 | ... () , self . alias_count () , self . complemented_count () , self . body , self . original_id)
     |                                                                 ^^^^^^^^^^^
     |
     = note: `#[deny(unaligned_references)]` on by default
     = warning: this was previously accepted by the compiler but is being phased out; it will become a hard error in a future release!
     = note: for more information, see issue #82523 <https://github.com/rust-lang/rust/issues/82523>
     = note: fields of packed structs are not properly aligned, and creating a misaligned reference is undefined behavior (even if that reference is never dereferenced)
     = help: copy the field contents to a local variable, or replace the reference with a raw pointer and use `read_unaligned`/`write_unaligned` (loads and stores via `*p` must be properly aligned even when using raw pointers)
     = note: this error originates in the macro `$crate::format_args` which comes from the expansion of the macro `write` (in Nightly builds, run with -Z macro-backtrace for more info)
...
error: `Debug` can't be derived on this `#[repr(packed)]` struct that does not derive `Copy`
    --> ruby-structs/src/ruby_2_6_2.rs:7583:10
     |
7583 | #[derive(Debug)]
     |          ^^^^^
     |
     = warning: this was previously accepted by the compiler but is being phased out; it will become a hard error in a future release!
     = note: for more information, see issue #82523 <https://github.com/rust-lang/rust/issues/82523>
     = note: this error originates in the derive macro `Debug` (in Nightly builds, run with -Z macro-backtrace for more info)
```
### Additional context
Add any other context about the problem here.

### Notify maintainers
@viraptor

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.8.1`
 - channels(viraptor): `"home-manager-21.11.tar.gz, nixpkgs-22.11-darwin, unstable"`
 - channels(root): `"nixpkgs-22.11-darwin"`
 - nixpkgs: `/Users/viraptor/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205715
