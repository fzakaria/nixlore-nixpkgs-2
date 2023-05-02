From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc: undeterministic info pages
Date: Tue, 02 May 2023 12:35:30 +0000
Message-ID: <229470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229470
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A pkgsStatic.buildPackages.gccCrossStageStatic.cc --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A pkgsStatic.buildPackages.gccCrossStageStatic.cc)
```
### Additional context

An example of a diff can be found at https://reproducible.nixos.org/nixos-iso-minimal-r13y/diff/a7ca61e3544ed4d048e59882fae1eb24dbc04f0f5e7b832202581193b2eeca67-ee6aa0602d40df3930bb7192c44be53c703d9b49512904e39ee93b7b09333eb7.html (in `/nix/store/4rll8l0q3ycfpykwn1wqk93x1jqayqkl-x86_64-unknown-linux-musl-stage-static-gcc-12.2.0.drv` which was built from da45bf6ec7bbcc5d1e14d3795c025199f28e0de0)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229470
