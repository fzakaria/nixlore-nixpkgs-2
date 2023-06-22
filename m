From: "samchan0221" <samchan0221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Program linked to the wrong libc.so.6 after updated nixpkgs flake input to 23.05 (version `GLIBC_ABI_DT_RELR' not found)
Date: Thu, 22 Jun 2023 05:34:24 +0000
Message-ID: <239111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239111
X-GitHub-Login: samchan0221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I upgraded to nixpkgs to 23.05, the following happens to my rust program which was fine in 22.11.
```
$ cargo run
    Finished dev [unoptimized + debuginfo] target(s) in 0.16s
     Running `target/debug/demo`
target/debug/demo: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libc.so.6: version `GLIBC_ABI_DT_RELR' not found (required by /nix/store/dg8mpqqykmw9c7l0bgzzb5znkymlbfjw-glibc-2.37-8/lib/libdl.so.2)
target/debug/demo: /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libc.so.6: version `GLIBC_ABI_DT_RELR' not found (required by /nix/store/dg8mpqqykmw9c7l0bgzzb5znkymlbfjw-glibc-2.37-8/lib/libpthread.so.0)
```
And then I looked at the library we linked to and maybe the library we want to linked to.
```
$ readelf -sW /nix/store/9xfad3b5z4y00mzmk2wnn4900q0qmxns-glibc-2.35-224/lib/libc.so.6 | grep GLIBC_ABI
<empty-output>
```
```
$ readelf -sW /nix/store/dg8mpqqykmw9c7l0bgzzb5znkymlbfjw-glibc-2.37-8/lib/libc.so.6 | grep GLIBC_ABI
   814: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  ABS GLIBC_ABI_DT_RELR
  6589: 0000000000000000     0 OBJECT  GLOBAL DEFAULT  ABS GLIBC_ABI_DT_RELR
```
Is there something wrong with the linker?

### Steps To Reproduce
Steps to reproduce the behavior:
run my minimal repo:  https://github.com/samchan0221/nix-reqwest-demo

### Expected behavior
It should run, maybe the linker should use the glibc-2.37 instead of 2.25?

### Additional context
For less noise I commented out all my rustc flags in ~/.cargo/config.toml

### Notify maintainers

don't know if I @ the right person.
@amjoseph-nixpkgs

### Metadata
Channels should not matter because I'm using flake. But I'll put it there as well.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90.1-microsoft-standard-WSL2, Ubuntu, 20.10 (Groovy Gorilla), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.12.0`
 - channels(sam_chan): `"nixpkgs-22.11.tar.gz, rust-overlay"`
 - nixpkgs: `/home/user/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239111
