From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mips64: have mips64el chips auto-detect abi=n64
Date: Mon, 21 Feb 2022 04:55:48 +0000
Message-ID: <161159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161159
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds an additional two-line patch to the code which calculates a `hostPlatform` based on the `builtins.system` provided by the `nix` interpreter, which is in turn derived from the runtime CPU.

If the runtime CPU is a 64-bit mips chip running on a little-endian kernel, and the user has not specified otherwise, this commit will cause nixpkgs to assume the "n64" ABI.

All mips64 chips are capable of supporting all the mips ABIs.

The n64 ABI was chosen because boost's user-scheduled threading (which     nix requires) currently does not support the n32 ABI -- it lacks the    assembler file which explains how to save and restore the processor    state for that ABI.  This is also the ABI that Debian has chosen for    this platform.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [X] mips64el-linux
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161159
base-commit: 2c95971556400c470211f475802e4a04804a79a0
