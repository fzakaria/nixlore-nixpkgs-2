From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: compiler-rt-5.0.2: failed to build on x86_64-darwin
Date: Wed, 20 Oct 2021 07:07:19 +0000
Message-ID: <142309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142309
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Patching fails for compiler-rt-5.0.2.

### Steps To Reproduce
```
darwin-rebuild switch --flake .

cat flake.lock
...
    "nixpkgs": {
      "locked": {
        "lastModified": 1634436779,
        "narHash": "sha256-D/nrXTWpe1bPIjFy85sgiLHYqu+AeaC6v5/+KlA9PRg=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "9aeeb7574fb784eaf6395f4400705b5f619e6cc3",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
...
```

### Expected behavior
compiler-rt-5.0.2 builds

### Additional context
```
nixos-config on  main [$] ❯ darwin-rebuild switch --flake .
building the system configuration...
trace: warning: literalExample is deprecated, use literalExpression instead, or use literalDocBook for a non-Nix description.
error: builder for '/nix/store/323fv8dcfnh6f8nbgldbjivn3malnbsw-compiler-rt-5.0.2.drv' failed with exit code 1;
       last 10 log lines:
       > patching file lib/sanitizer_common/sanitizer_common_interceptors_ioctl.inc
       > Hunk #1 succeeded at 363 with fuzz 2 (offset -7 lines).
       > patching file lib/sanitizer_common/sanitizer_platform_limits_posix.cc
       > Hunk #1 FAILED at 143.
       > Hunk #2 succeeded at 455 with fuzz 2 (offset -5 lines).
       > Hunk #3 succeeded at 821 with fuzz 1 (offset -2 lines).
       > 1 out of 3 hunks FAILED -- saving rejects to file lib/sanitizer_common/sanitizer_platform_limits_posix.cc.rej
       > patching file lib/sanitizer_common/sanitizer_platform_limits_posix.h
       > Hunk #1 succeeded at 1004 (offset 21 lines).
       > Hunk #2 succeeded at 1348 with fuzz 1 (offset 21 lines).
       For full logs, run 'nix log /nix/store/323fv8dcfnh6f8nbgldbjivn3malnbsw-compiler-rt-5.0.2.drv'.
error: 1 dependencies of derivation '/nix/store/8fg53r7b29nrvl9vf4n5k0nd7ssp4lih-clang-wrapper-5.0.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/26i5cmz5vy5hdpw6zwfxcw8nqgjii0la-stdenv-darwin.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nhjqivjaqj5qcxivglgyz6pqvv34mryk-pinentry-1.1.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/l9cdhimbjcxir0g3fhgsj00dqgdnsqyz-system-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cg7mnzk1f5yldvayykgc9vhbfxcrhwca-darwin-system-21.11.20211017.9aeeb75+darwin4.e1a3f72.drv' failed to build
nixos-config on  main [$] took 5m39s ❯
```

### Metadata
```
nix-shell -p nix-info --run "nix-info -m"
warning: warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
warning: warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - channels(ivan): `"darwin, nixpkgs-21.11pre294296.12e7af1cfb3"`
warning: warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/Users/ivan/.nix-defexpr/channels/nixpkgs`
```

update: I see that the package is marked broken for both darwin platforms in nixos-unstable: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/compilers/llvm/5/compiler-rt/default.nix#L104

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142309
