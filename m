From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: darling.src: case conflict causes fixed-output-derivation hash mismatch
Date: Thu, 25 Jun 2020 09:46:49 +0000
Message-ID: <91480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91480
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The definition for [darling's src attribute](https://github.com/nixos/nixpkgs/blob/2cd2e7267e5b9a960c2997756cb30e86f0958a6b/pkgs/os-specific/darwin/darling/default.nix#L7-L17) is derived from a GitHub archive that contains contents that differ only by case. This causes a hash mismatch in the fixed output derivation.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-build -A hello` without any cache

Or more practically, try to build the src attribute by clearing the hash:
```nix
    let pkgs = import <nixpkgs> {}; in
    pkgs.fetchzip {
      url = "https://github.com/darlinghq/darling/archive/d2cc5fa748003aaa70ad4180fff0a9a85dc65e9b.tar.gz";
      sha256 = "0000000000000000000000000000000000000000000000000000";
      postFetch = ''
        # Get rid of case conflict
        mkdir $out
        cd $out
        tar -xzf $downloadedFile --strip-components=1
        rm -r $out/src/libm
      '';
    }
```
Observe the hash is `0krlrb75fcfa52kx1nvlpyxk060zk2931hfw6g86k5nmzfv9hyxa`, but is expected to be `11b51fw47nl505h63bgx5kqiyhf3glhp1q6jkpb6nqfislnzzkrf`. May depend on local filesystem behavior.

**Additional context**

Comparing a diff of the two outputs. One fetched from hydra, one fetched locally:
```
Only in /nix/store/a18g6gvfs8xbw33a9hq9nh3g3sl8r83p-source/src/OpenDirectory: include
Only in /nix/store/f5c24j2dg02zb4386vyrw40hj6v1c051-source/src: opendirectory
```
**Notify maintainers**
cc @matthewbauer as listed maintainer

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(lorne): `"darwin, nixpkgs-20.09pre228453.dcb64ea42e6"`
 - channels(root): `""`
 - nixpkgs: `/Users/lorne/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: darling.src
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91480
