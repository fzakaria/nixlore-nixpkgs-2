From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: grub2: unreproducible localization resources
Date: Tue, 25 Jul 2023 10:15:39 +0000
Message-ID: <245356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245356
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A grub2 --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A grub2)
```
### Additional context

https://reproducible.nixos.org/nixos-iso-minimal-runtime/diff/76610f85a7c73b54e1ec6fdee1982929a5391d7122f590d0cc7eeae4fee9f5c9-9ca84891f8328dd999d6e6373b10cb8018ab97814d9c28f00148901d5137577a.html

possibly related: https://savannah.gnu.org/bugs/?59658

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245356
