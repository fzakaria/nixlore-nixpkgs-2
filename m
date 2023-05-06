From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire: doc output search index is not reproducible
Date: Sat, 06 May 2023 08:03:01 +0000
Message-ID: <230279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230279
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A pipewire.doc --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A pipewire)
```
### Additional context

It seems the documentation search index is the culprit:

https://reproducible.nixos.org/nixos-iso-gnome-runtime/diff/a362c2bcd1fe8aafccd19dacff2ad3e6031a6f4750ab9e08623ea854fcbd64ef-f72c10ba084a98d3dac5e9a651bee1a0f3e07964d3e973288b66ae0e907cea5b.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230279
