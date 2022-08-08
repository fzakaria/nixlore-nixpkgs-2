From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zig: builds for -march=native by default
Date: Mon, 08 Aug 2022 13:53:04 +0000
Message-ID: <185665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185665
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`zig` as currently used in nixpkgs builds for the current machine's native CPU architecture instead of baseline x86-64, resulting in SIGILLs on older machines.

### Steps To Reproduce
1. `nix build nixpkgs#ncdu --rebuild` on a machine with AVX512
2. Disassemble the resulting binary
3. Observe AVX512

### Expected behavior
The resulting binaries are not built with extended instructions.

### Additional context
Do we really need to wrap zig for this?

### Notify maintainers
@aiotter @andrewrk @AndersonTorres

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185665
