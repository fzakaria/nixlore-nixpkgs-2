From: "magneticflux-" <magneticflux-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Valgrind package still `availableOn` AVX-512 platforms
Date: Sat, 26 Aug 2023 21:12:55 +0000
Message-ID: <251673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251673
X-GitHub-Login: magneticflux-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Checking `lib.meta.availableOn stdenv.hostPlatform valgrind` does not return `false` when the platform is using AVX-512 instructions (which Valgrind currently does not support: https://bugs.kde.org/show_bug.cgi?id=383010).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a `<nixpkgs>` with `localSystem.gcc.arch == "skylake-avx512"`
2. Build `libpsl` using AVX-512 instructions
3. Observe `valgrind` runs and fails with `unhandled instruction bytes: 0x62 0xF1 0x7F 0x28 0x7F 0x84 0x24 0xA8 0xFF 0xFF` somewhere inside of `glibc`(?)

### Expected behavior
Valgrind should be disabled in an AVX-512 `pkgs` environment.

### Additional context
`libpsl` tests Valgrind support here: https://github.com/NixOS/nixpkgs/blob/5690c4271f2998c304a45c91a0aeb8fb69feaea7/pkgs/development/libraries/libpsl/default.nix#L18C45-L18C94

I fixed this in my own configs with this overlay:
```nix
final: prev: {
  valgrind = prev.valgrind.overrideAttrs (finalAttrs: prevAttrs: {
    meta = prevAttrs.meta // {
      badPlatforms = [
        {
          parsed = { };
          avx512Support = true;
        }
      ];
    };
  });
}
```
The `parsed = { };` line is needed to pass a check in `lib.meta.platformMatch` and also match any set, but it seems a little cruft-y?

I built `libpsl` like this:
```nix
(import <nixpkgs> {
  localSystem = {
    system = "x86_64-linux";
    gcc.arch = "skylake-avx512";
    gcc.tune = "skylake-avx512";
  };
}).libpsl
```
### Notify maintainers

- @alyssais previously worked on Valgrind supported/broken platforms
- @edolstra is the maintainer

### Metadata
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.11, NixOS, 23.11 (Tapir), 23.11pre518598.5690c4271f29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251673
