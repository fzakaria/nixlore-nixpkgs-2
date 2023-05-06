From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma5Packages.kio: outputs unreproducible documentation
Date: Sat, 06 May 2023 08:12:37 +0000
Message-ID: <230282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230282
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A plasma5Packages.kio --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A plasma5Packages.kio)
```
### Additional context

It seems it uses unstable identifiers in the documentation output (https://reproducible.nixos.org/nixos-iso-gnome-runtime/diff/d172aaa0b7bae08a0ec9666120592144aada1bf1fa3c72c6d8c06815d96371f4-f606d33a7f833868fe34fb951c6f04993c6d9f1849b4100a597c827610cbd036.html). This can often be fixed by passing the 'generate.consistent.ids' flag to docbook (see e.g. https://marc.info/?l=bind-workers&m=144228535428181).

Also, shouldn't the docs be in a separate doc output?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230282
