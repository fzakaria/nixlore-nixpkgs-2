From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: suitesparse: issue with dylib paths on Darwin
Date: Wed, 02 Sep 2020 22:54:00 +0000
Message-ID: <96981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96981
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When building octave on Darwin, I found that dylib paths to suitesparse libraries embedded in the octave binary were just unqualified relative filenames, not absolute store paths, causing loading errors.

**To Reproduce**
Steps to reproduce the behavior:
1. Build `octaveFull` on Darwin with nixpkgs master
2. Inspect the resulting `octave-gui` binary using `otool -L /nix/store/.../libexec/octave/5.2.0/exec/x86_64-apple-darwin19.5.0/octave-gui`
3. Observe unqualified paths to various suitesparse libraries

**Expected behavior**
I believe this issue should be fixed by https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/setup-hooks/fix-darwin-dylib-names.sh, which is referenced by suitesparse already.  However there is a fix in place for a more specific issue (I believe dylib paths referencing the build dir) which seems to be shadowing the normal `fixDarwinDylibNames` function: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/science/math/suitesparse/default.nix#L62-L81.  I worked round this by simply renaming the function (will make a PR), but it's possible there's a better fix.

**Notify maintainers**

@ttuegel

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS `
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(...): `"nixpkgs-20.09pre239985.a332da8588a"`
 - nixpkgs: `/Users/.../.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96981
