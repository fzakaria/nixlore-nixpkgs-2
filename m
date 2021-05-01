From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox-esr segfaults when playing media
Date: Sat, 01 May 2021 16:42:41 +0000
Message-ID: <121408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121408
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
https://hydra.nixos.org/build/142427422/nixlog/2
```
machine # [   87.445436] MediaDe~hine #1[1250]: segfault at 0 ip 00007fce8cf2fca9 sp 00007fce6af88e00 error 4 in libmozsandbox.so[7fce8cf25000+f000]
machine # [   87.449473] Code: 74 13 89 cf 81 e7 00 10 00 00 74 09 80 3a 00 0f 84 cd 00 00 00 48 c7 c3 da ff ff ff 48 85 f6 0f 84 b4 01 00 00 83 f8 9c 74 09 <80> 3a 2f 0f 85 f5 00 00 00 89 cf 81 e7 ff f6 ff ff 0f 84 cf 00 00
```
**To Reproduce**
Steps to reproduce the behavior:
1. Run `nix-build ./nixos/release.nix -A tests.firefox-esr.x86_64-linux`

**Expected behavior**
A clear and concise description of what you expected to happen.

The test should pass.

**Screenshots**
If applicable, add screenshots to help explain your problem.

It hangs forever waiting for audio to happen.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

Recent changes:
@petabyteboy for Rust #121290
@mweinelt as maintainer

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - firefox-esr
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/121408
