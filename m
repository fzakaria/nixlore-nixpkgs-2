From: "Ivan-Velickovic" <Ivan-Velickovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `-iframework` wrongly passed to certain targets of GCC on Darwin host
Date: Mon, 25 Sep 2023 12:50:41 +0000
Message-ID: <257258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257258
X-GitHub-Login: Ivan-Velickovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When building certain ARM GCC cross-compilers on an x86 Darwin host, the `-iframework` flag is passed erroneously. The two cross-compilers that I have reproduced the issue for is `aarch64-none-elf` and `aarch64-unknown-linux-gnu`. Neither of these is targeting Darwin/macOS and hence the `-iframework` flag is expected to be unrecognisable to GCC.

I do not have access to an ARM64 Darwin machine, so do not know if the issue is reproducible there.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Enter a Nix shell using the cross-compiler with `nix-shell -p pkgsCross.aarch64-embedded.buildPackages.gcc` or `nix-shell -p pkgsCross.aarch64-multiplatform.buildPackages.gcc`
2. Run any command invoking the compiler, such as `aarch64-none-elf-gcc --version`
3. Observe the following behaviour: `aarch64-none-elf-gcc: error: unrecognized command-line option ‘-iframework’`

### Expected behavior
No error message about `-iframework`.

### Notify maintainers

@vcunat @Ericson2314

### Metadata
```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.16.1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257258
