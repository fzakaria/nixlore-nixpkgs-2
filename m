From: "eddyb" <eddyb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rustup isn't patching binaries in `$sysroot/libexec`.
Date: Thu, 11 Aug 2022 06:02:18 +0000
Message-ID: <186052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186052
X-GitHub-Login: eddyb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
RA (`rust-analyzer`, the Rust LSP, in my case used from VSCode) started erroring like this:

```sh
Failed to run proc-macro server from path
  /home/eddy/.rustup/toolchains/nightly-x86_64-unknown-linux-gnu/libexec/rust-analyzer-proc-macro-srv,
  error: Os { code: 2, kind: NotFound, message: "No such file or directory" }
```

I believe that `libexec` binary was added to Rust nightlies by @fasterthanlime's recent PR:
* https://github.com/rust-lang/rust/pull/99756

(I should've noticed this sooner, but I guess I hadn't updated everything involved yet?)

### Steps To Reproduce
Steps to reproduce the behavior:
1. `rustup update nightly`
2. `patchelf --print-interpreter $(rustc --print=sysroot)/{bin/rustc,libexec/rust-analyzer-proc-macro-srv}`

### Expected behavior
Binaries in `bin` and `libexec` should be `patchelf`'d the same way - however, what we get is:
```console
$ patchelf --print-interpreter $(rustc --print=sysroot)/bin/rustc
/nix/store/f3qlm2873bxlhxns4lrmrinvbzn933pj-glibc-2.34-210/lib/ld-linux-x86-64.so.2
$ patchelf --print-interpreter $(rustc --print=sysroot)/libexec/rust-analyzer-proc-macro-srv
/lib64/ld-linux-x86-64.so.2
```

### Additional context
I believe this is happening because the `rustup` auto-`patchelf` logic hardcodes `bin`/`lib`:
https://github.com/NixOS/nixpkgs/blob/aaa1c973c8c189195e1b1a702d3b74dbcde91538/pkgs/development/tools/rust/rustup/0001-dynamically-patchelf-binaries.patch#L18-L19

Presumably the `p.ends_with("bin")` there should be changed to `p.ends_with("bin") || p.ends_with("libexec")`?

### Notify maintainers
@mic92

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.28, NixOS, 20.09pre-git (Nightingale), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.9.1`
 - channels(eddy): `"nixpkgs-22.11pre388097.9a17f325397"`
 - channels(root): `"nixos-20.09pre218613.ae6bdcc5358"`
 - nixpkgs: `/home/eddy/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186052
