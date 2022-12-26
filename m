From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim: not reproducible
Date: Mon, 26 Dec 2022 16:09:05 +0000
Message-ID: <207841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207841
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A neovim-unwrapped --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A neovim-unwrapped)
```
### Additional context

Looks like symbol ordering differences:

https://arnout.engelen.eu/nixos-iso-minimal-r13y/diff/920d84f089e8886aa39acc4207d7f90ac5ae43b054e6fd8732078786606742c0-4085ebae56c50404010df279284956b5d9b6eb695c716ef7aeb22ea8a7c631f9.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207841
