From: "tenarchits" <tenarchits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Install of mercurial aborts with assertion failed (size_ < capacity_) in attr-set.hh
Date: Tue, 09 Feb 2021 05:43:08 +0000
Message-ID: <112465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112465
X-GitHub-Login: tenarchits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Running `nix-env --install mercurial` on current Mac (M1 running x86 binaries) fails with
```
$ nix-env --install mercurial
warning: there are multiple derivations named 'mercurial-5.6'; using the first one
installing 'mercurial-5.6'
Assertion failed: (size_ < capacity_), function push_back, file src/libexpr/attr-set.hh, line 54.
Abort trap: 6
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env --install mercurial`

**Additional context**
Several bugs reference this error message (https://github.com/NixOS/nix/issues/3140, https://github.com/NixOS/nixpkgs/issues/72034).  It appears that bug was fixed in Nix 2.3.4.  I am running 2.3.10 and still seeing the same error message.

**Notify maintainers**
@edolstra

**Metadata**
````
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.3.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(archit): `"nixpkgs-21.03pre268211.8e364d26848"`
 - nixpkgs: `/Users/archit/.nix-defexpr/channels/nixpkgs`
````

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: mercurial
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112465
