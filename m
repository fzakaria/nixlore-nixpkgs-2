From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibcLocales: locale-archive not reproducible
Date: Tue, 25 Jul 2023 10:22:27 +0000
Message-ID: <245360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245360
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A glibcLocales --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A glibcLocales)
```
### Additional context

https://reproducible.nixos.org/nixos-iso-minimal-r13y/diff/a5b3d7c7fa7c4b466f81cc390b0c87c59fc78a650e277a7e8f5339f84a54dff2-038a1fe81e3a2e2fe8bc7e3ff517c0cf41494c88116a14d502a6589dbae6af39.html

according to [this manpage](https://www.man7.org/linux/man-pages/man1/localedef.1.html), "A locale archive is a memory-mapped file which contains all the system-provided locales" - oh great

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245360
