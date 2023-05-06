From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt6Packages.qtdeclarative: does not build reproducibly
Date: Sat, 06 May 2023 08:27:48 +0000
Message-ID: <230291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230291
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A qt6Packages.qtdeclarative --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A qt6Packages.qtdeclarative)
```
### Additional context

https://reproducible.nixos.org/nixos-iso-gnome-runtime/diff/a1c9c89fb3168282d64c64feff4b1114a7baf686bbaf93be3559d08c1cf2b238-ba6832ff08079ae4ec355297f0e39f4114b11a77eb22315c2e5eed514494ec34.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230291
