From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: separateDebugInfo breaks static builds on libs without executables/bin outputs
Date: Sat, 04 Mar 2023 09:58:59 +0000
Message-ID: <219466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219466
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
If a derivation only outputs non-elf files and static libraries (which is often the case on libraries in pkgsStatic) then setting separateDebugInfo to true will break the build with:
```
error: builder for '/nix/store/kv4ha6bxy6983cpyrsiikdj8d371snix-unibilium-static-x86_64-unknown-linux-musl-2.1.1.drv' failed to produce output path for output 'debug' at '/nix/store/kv4ha6bxy6983cpyrsiikdj8d371snix-unibilium-static-x86_64-unknown-linux-musl-2.1.1.drv.chroot/nix/store/2kxkaxkjckk4hl0kq8gqz8ggl7sbmjsi-unibilium-static-x86_64-unknown-linux-musl-2.1.1-debug'

```
because no elf files were stripped to $debug, so $debug was not created at all.

### Steps To Reproduce
Steps to reproduce the behavior:
1. edit unibilium to have separateDebugInfo set to true
2. build pkgsStatic.unibilium

### Expected behavior
it builds

### Additional context
See #219400 

I think this only comes up now because for example glib has a bin output, and this is enough to create a debug output even in pkgsStatic.

Reproduced on dcc47fef8bd1e91baeab8fb34a35337ab8f3a3fd (current nixos-unstable-small)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/219466
