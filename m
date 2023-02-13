From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireguard-tools: crosscompiled wg-quick did not have its shebang rewritten to bash
Date: Mon, 13 Feb 2023 02:37:33 +0000
Message-ID: <216106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216106
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I cross-compiled a system from x86_64-linux to aarch64-linux. It largely works, however `wg-quick` command fails with the following error:
```
/run/current-system/sw/bin/wg-quick: /nix/store/fk4xd1wjakvaa8rzqa9034gf2jdx5q4m-wireguard-tools-aarch64-unknown-linux-gnu-1.0.20210914/bin/.wg-quick-wrapped: /bin/bash: bad interpreter: No such file or directory
/run/current-system/sw/bin/wg-quick: line 28: /nix/store/fk4xd1wjakvaa8rzqa9034gf2jdx5q4m-wireguard-tools-aarch64-unknown-linux-gnu-1.0.20210914/bin/.wg-quick-wrapped: Success
```
The `.wg-quick-wrapped` seems to have the original `#!/bin/bash` shebang, whereas the x86-native `wg-quick` has had it properly rewritten.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build '<nixpkgs>' -A pkgsCross.aarch64-multiplatform.wireguard-tools`
2. `head -n3 ./result/bin/.wg-quick-wrapped`
3. Try running this `wg-quick` from an aarch machine?

### Expected behavior

wg-quick’s shebang is rewritten just like it is for native builds.

### Additional context

### Notify maintainers

### Metadata

Reproduction verified at https://github.com/NixOS/nixpkgs/commit/469aec905bab3be98838c7eb996ceffb2ea44404

---
GitHub: https://github.com/NixOS/nixpkgs/issues/216106
