From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] llvmPackages_15: init at `15.0.7`
Date: Fri, 07 Oct 2022 22:19:13 +0000
Message-ID: <194634.c1272129132@nixpkgs.nixlore.dev>
In-Reply-To: <194634@nixpkgs.nixlore.dev>
References: <194634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194634#issuecomment-1272129132
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With https://github.com/NixOS/nixpkgs/pull/194634/commits/974ea1c842744909fff714babe740dabd4d2e67e this now builds on `aarch64-darwin`.

Testing `x86_64-darwin` now; hopefully it Just Works 🤞.

---

Update: `lldb` fails to build on `x86_64-darwin`; it's failing on `#include <bsm/audit_session.h>` and `CPU_SUBTYPE_ARM64E` not being present in `mach/machine.h` 😕

#### `<bsm/audit_session.h>`

This isn't an issue on `aarch64-darwin` because we use a newer SDK there:
https://github.com/NixOS/nixpkgs/blob/4a1fb3a5cc22315e3e974f4a5f48de72073f4e9b/pkgs/top-level/darwin-packages.nix#L45

This is the change in upstream causing the issue: https://github.com/llvm/llvm-project/commit/b945b62cf35e1b45ffb9233958756743b2b5fd46

`lldb` appears to only use `AU_SESSION_FLAG_HAS_GRAPHIC_ACCESS` from `audit_session.h` which, worst case, would be easy to stub or patch out.

Fortunately, this header is available in the macOS 10.12 SDK (i.e. `nixpkgs.darwin.apple_sdk.sdk.dev`). Is it okay for me to depend on this header? [This](https://github.com/NixOS/nixpkgs/blob/299ec2c676e91e6a93b5d432b277f02d3072bdf8/pkgs/development/libraries/webkitgtk/default.nix#L168) was the only precedent in `nixpkgs` I could find:

https://github.com/NixOS/nixpkgs/blob/299ec2c676e91e6a93b5d432b277f02d3072bdf8/pkgs/development/libraries/webkitgtk/default.nix#L168

#### `CPU_SUBTYPE_ARM64E`

For `CPU_SUBTYPE_ARM64E` I am not sure why we're just hitting this issue now; it appears to have been added in LLVM 13? https://github.com/llvm/llvm-project/commit/479b672ff9a9230dee37fad97413a88bc0ab362b

Edit: oh, of course; `lldb` is marked as broken for LLVM 13 and 14:

https://github.com/NixOS/nixpkgs/blob/88a2353643ab4374d5b9ea238a7c658878abace8/pkgs/development/compilers/llvm/13/lldb/default.nix#L105

https://github.com/NixOS/nixpkgs/blob/299ec2c676e91e6a93b5d432b277f02d3072bdf8/pkgs/development/compilers/llvm/14/lldb/default.nix#L119

It's not marked as broken in `llvmPackages_git` but I'm willing to bet that has the same issue.

---

Fixed in https://github.com/NixOS/nixpkgs/pull/194634/commits/040efedbb3ce71ba101a7e9a269b0bbbf03eece7 and opened #195013 to fix lldb 14 and lldb 13 on macOS x86_64.
