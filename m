From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcamera: does not build reproducibly
Date: Sat, 06 May 2023 08:25:25 +0000
Message-ID: <230289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230289
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A libcamera --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A libcamera)
```
https://reproducible.nixos.org/nixos-iso-gnome-runtime/diff/ca6a6c175d00d0d339adf9e2936a13f8ed3022f5f962bb230a6f58f07e0c0952-77efcdf3af00279338cf4bfa507ce57839aa38153d631243eabb8728f1e741d5.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230289
