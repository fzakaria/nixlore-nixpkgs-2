From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pandoc job fails on release
Date: Sat, 05 Sep 2020 00:48:22 +0000
Message-ID: <97170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97170
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg and release channels are broken

example ofborg output: https://gist.github.com/GrahamcOfBorg/1f9a94055ab93cda2d381a535ed55493

did a git bisect find offending commit 05bf5320827

failure can be reproduced locally by running:
```
nix-build pkgs/top-level/release.nix -A unstable --show-trace
```
cc @peti

example output:
```
$ nix-build pkgs/top-level/release.nix -A unstable --show-trace
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: lib.zip is deprecated, use lib.zipAttrsWith instead
error: while evaluating the attribute 'constituents' of the derivation 'nixpkgs-20.09pre1234.abcdef' at /home/jon/projects/nixpkgs/pkgs/build-support/trivial-builders.nix:7:7:
while evaluating the attribute 'pandoc.x86_64-linux' at undefined position:
attribute 'x86_64-linux' missing, at /home/jon/projects/nixpkgs/pkgs/top-level/release.nix:98:15
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97170
