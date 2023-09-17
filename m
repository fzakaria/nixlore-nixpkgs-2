From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: feature request: fetchZip: repack option to recompress the output
Date: Sun, 17 Sep 2023 11:47:43 +0000
Message-ID: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some fetched source (such as `kicad.libraries.packages3d.src`) is rather large (~1GB download, ~5.5GB uncompressed).
Even though the package that uses it may discard or compress a lot of that (down to ~1.6GB total size of `packages3d`),
the intermediate step of the fetcher can unnecessarily hit Hydra's 3GB output limit.

### Suggested solution(s?)
Unpacking the fetched archive is still necessary because the fetched archive's hash may not be stable.
We can however repack it for the `unpackPhase` of a consuming `mkDerivation` to unpack it.

This would break compatibility with `nix-prefetch-url`,
but may be side-stepped by using [nix-prefetch](https://github.com/msteen/nix-prefetch) which appears to reuse the nixpkgs implementation of each fetcher.

### Notify maintainers
@Ericson2314  as a code owner of nixpkgs internals
@oxij as a recent active contributor to fetchZip (which is where i think this feature needs to be implemented)
@SuperSandro2000 as someone who added a bunch of features to fetchFromGitLab
none of you are probably the right people, but maybe one of you knows who to ping :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255657
