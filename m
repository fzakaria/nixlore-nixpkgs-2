From: "ul" <ul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libsoundio fails to build on macOS 12.5.1 (21G83) Mac mini (M1, 2020)
Date: Fri, 19 Aug 2022 01:03:10 +0000
Message-ID: <187375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187375
X-GitHub-Login: ul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behaviour:
1. `nix-shell -p libsoundio` 

#### Expected behaviour

Shell opens with libsoundio available.

#### Actual behaviour

Build fails with the error `In file included from ../src/pulsecore/core-util.c:114:
/nix/store/b9bh3z78rqff14bf0fd78xb07b5cnwdw-clang-wrapper-11.1.0/resource-root/include/cpuid.h:11:2: error: this header is for x86 only`.

Note that even tho error itself belongs to a dependency `libpulseaudio`, I'm reporting `libsoundio` because I assume `libpulseaudio` shouldn't be a dependency when building for macOS, or at least there should be a way to disable it.

### Build log
https://gist.github.com/ul/4df57c6b3d37fdf0704510d88abd8a61

### Additional context
Add any other context about the problem here.

### Notify maintainers
@andrewrk 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.5.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.10.3`
 - channels(ul): `""`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187375
