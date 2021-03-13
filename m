From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `sccache` marked as Linux-only
Date: Sat, 13 Mar 2021 22:22:33 +0000
Message-ID: <116251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116251
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

It looks like the `sccache-dist` was added to the `sccache` package, which is Linux-only. Later, a PR was accepted that marked the entirety of `sccache` as Linux-only when it absolutely works on macOS and probably (though I don't run them) BSD variants. This seems like an incorrect way to include the `sccache-dist` utility and instead should have been included as a separate package to avoid breaking this package for non-Linux operating systems.

https://github.com/NixOS/nixpkgs/commit/2a0d3cc90764141a076995534a04be9f17e0c40d
https://github.com/NixOS/nixpkgs/commit/a094d0e0e4804dfa2a28eb81b4db683aee2d2604

**To Reproduce**
Steps to reproduce the behavior:
1. Install `sccache` on a macOS machine with an up-to-date unstable channel.

**Expected behavior**
`sccache` should be installable on its supported platforms, in this case `macOS`.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(david): `"darwin, home-manager, nixpkgs-21.05pre274251.f5f6dc053b1"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/Users/david/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - sccache
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116251
