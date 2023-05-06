From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tiff: does not consistently convert UTF-8 quotes to ASCII in docs
Date: Sat, 06 May 2023 08:15:57 +0000
Message-ID: <230283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230283
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A tiff.doc --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A tiff)
```
### Additional context

it seems (https://reproducible.nixos.org/nixos-iso-gnome-runtime/diff/e0d89c3c9c4c52083c726a2c0bdcc6166e48c9b11f23d08c7aa544e585050917-5609f1850fa5ee67250ed23fd4ac56065e0f51e850e07f6b2460ba19973c9a42.html) the documentation generation is not consistent in whether it creates UTF-8 quotes (`’`) or regular ASCII ones (`'`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230283
