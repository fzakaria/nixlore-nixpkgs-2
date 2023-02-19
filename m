From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zram-generator: cross-compiled zram-generator produces binaries for the host platform
Date: Sun, 19 Feb 2023 22:44:29 +0000
Message-ID: <217239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217239
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When building `pkgsCross.aarch64-multiplatform.zram-generator` the contained `zram-generator` binary is for execution by the `buildPlatform` such as x86_64 rather than aarch64.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.zram-generator`;
2. `patchelf --print-interpreter result/lib/systemd/system-generators/zram-generator`;
3. (optional) attempt to execute `result/lib/systemd/system-generators/zram-generator` on an aarch64.

### Expected behavior

The produced `zram-generator` should be executable by aarch64 machines.

### Screenshots

N/A

### Additional context

N/A

### Notify maintainers

@nickcao

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.12, NixOS, 23.05 (Stoat), 23.05.20230219.efc5989`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `""`
 - channels(nagisa): `""`
 - nixpkgs: `/run/current-system/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217239
