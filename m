From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ruby: file ordering nondeterminism in gemspec
Date: Sat, 24 Sep 2022 08:02:59 +0000
Message-ID: <192729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192729
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

### Steps To Reproduce

    nix-build '<nixpkgs>' -A ... --check --keep-failed

You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:

    nix-store --read-log $(nix-instantiate '<nixpkgs>' -A ...)

### Additional context

Seems to be a file ordering issue while generating `lib/ruby/gems/2.7.0/specifications/default/openssl-2.1.3.gemspec`:
```
s.extra_rdoc_files·=·["CONTRIBUTING.md".freeze,·"README.md".freeze,·"README.ja.md".freeze]
```
vs
```
s.extra_rdoc_files·=·["CONTRIBUTING.md".freeze,·"README.ja.md".freeze,·"README.md".freeze]
```
https://arnout.engelen.eu/nixos-iso-minimal-r13y/diff/1205e66f115e1c11280b63e88a3f1a2c594be8e0bacebd3104e040c72486e979-ea4b8789da5bc010ad933dd96da343859194155194ff89c7594413b8214d714e.html

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192729
