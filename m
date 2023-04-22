From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim: does not build reproducibly
Date: Sat, 22 Apr 2023 11:35:30 +0000
Message-ID: <227598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227598
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A vim --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A vim)
```
### Additional context

It seems for me locally it creates a `vimdiff` symlink to the `vim` executable, where in the nix cache that only exists for the `vim-full` derivation

This package is part of the minimal iso build closure, so it shows up in http://reproducible.nixos.org/nixos-iso-minimal-r13y/

/cc @dasJ @equirosa

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227598
