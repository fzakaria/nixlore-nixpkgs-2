From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome.gnome-session: outputs documentation with unreproducible ids
Date: Sat, 06 May 2023 08:08:55 +0000
Message-ID: <230281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230281
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A gnome.gnome-session --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A gnome.gnome-session)
```
### Additional context

It seems it uses unstable identifiers in the documentation output (https://reproducible.nixos.org/nixos-iso-gnome-runtime/diff/7e066b3e0a9e41d38e5dda32f2bef66c64059667317775343b19bc383f64b920-944aae10257b53d61eed0269a72038e1d57ec3d9c5a5a1e5ca0694d3e6b4cb5e.html). This can often be fixed by passing the 'generate.consistent.ids' flag to docbook (see e.g. https://marc.info/?l=bind-workers&m=144228535428181).

Also, shouldn't the docs be in a separate `doc` output?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230281
