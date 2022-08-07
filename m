From: "Olliroxx" <Olliroxx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fetchzip` calls aren't picked up by tarballs.nixos.org
Date: Sun, 07 Aug 2022 14:46:29 +0000
Message-ID: <185565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185565
X-GitHub-Login: Olliroxx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
[This](https://github.com/NixOS/nixpkgs/blob/master/maintainers/scripts/find-tarballs.nix) is the file that gets the list of tarballs to mirror on `tarballs.nixos.org`. On line 21, it filters out all packages which do not have the hash mode `flat`. In [fetchzip](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchzip/default.nix#L34) it sets the `recursiveHash` option, which [sets the hash mode to recursive](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchurl/default.nix#L153), meaning anything that uses `fetchzip` (or others that use it, like `fetchFromGitHub`) isn't mirrored.

## Potential solutions:
Ignore it
Cons:
- Every package which fetches its source from github, gitlab or similar isn't covered by tarballs.nixos.org (but even if this was fixed, there won't be 100% coverage due to some packages using `fetchFromGitHub` in a way that uses `fetchGit` instead of `fetchzip`)

Pros:
- Minimal effort

Modify `fetchzip` to instead copy the result of a `fetchurl` call and unpack it (resulting in two derivations instead of one)
Cons:
- Requires rebuilding anything which uses `fetchzip`, and dependents (though I know `fetchurl` outputs are content addressed by default, could that be extended to the output of `fetchzip`?)
- More disk usage, though it'll almost definitely be garbage collected anyway

Pros:
- Feels like the least hacky solution

Modify find-tarballs.nix to also cache directories
Cons:
- [Also needs a modification to nix](https://github.com/NixOS/nix/blob/1385b2007804c8a0370f2a6555045a00e34b07c7/src/libstore/builtins/fetchurl.cc#L62)
- I feel like there was a reason this wasn't done in the first place?
- Sources will be uncompressed

Pros:
- Doesn't require a mass-rebuild of nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185565
