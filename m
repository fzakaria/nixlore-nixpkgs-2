From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wireplumber: does not generate docs deterministically
Date: Sat, 06 May 2023 08:24:09 +0000
Message-ID: <230288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230288
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A wireplumber.doc --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A wireplumber)
```
### Additional context

It seems `alltitles` in `share/doc/wireplumber/html/searchindex.js` is not ordered deterministically

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230288
