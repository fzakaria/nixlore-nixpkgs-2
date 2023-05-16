From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Broken `mkswap-<dev>-start` script
Date: Tue, 16 May 2023 12:41:46 +0000
Message-ID: <232229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232229
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The systemd unit generated for swap devices without random encryption fails, because of a regression introduced by https://github.com/NixOS/nixpkgs/pull/230153.

### Steps To Reproduce
- Use a swapdevice or swapfile without random encryption.
- Rebuild the system and restart
- The script `mkswap-<name>-start` service fails

### Expected behavior
The generated systemd unit does not fail.

### Screenshots

![image](https://github.com/NixOS/nixpkgs/assets/56401138/c0032f70-e05c-4b83-8cdb-16ae3267f770)
![image](https://github.com/NixOS/nixpkgs/assets/56401138/e046ded2-6aae-48ea-a879-f3c64a2ff528)

### Additional context
The change introduced by https://github.com/NixOS/nixpkgs/commit/21b6bec0ff14f55c37a655529d6ad2e81f1c4212#diff-fca54de1695c8ec4385ec5e8d7bbe1d805ec4fdc8172cf405d78299b4acf9795L250-R283 causes the last two lines to be generated even if `sw.randomEncryption.enable` is `false`. This can be fixed by adding a pair of parentheses around the string concatenation with `+` or by inlining the `concatLines` into the string as an interpolated expression.

Thankfully the borked `/swapfile swapfile` line causes the script to fail before an unintentional mkswap is executed.

### Notify maintainers

@mklca
@RaitoBezarius

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232229
