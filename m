From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ibus: does not build reproducibly
Date: Sat, 06 May 2023 08:26:45 +0000
Message-ID: <230290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230290
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A ibus --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A ibus)
```
### Additional context

https://reproducible.nixos.org/nixos-iso-gnome-runtime/diff/04da98f125e870a6e64e22abddfb0c8a1efad28ac88a405a5542288493ba0cb5-7fd954c900f9201647b92c93c6a211adbc117d2d132b8eaebd73a8d0d5e6cbc1.html

/cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230290
