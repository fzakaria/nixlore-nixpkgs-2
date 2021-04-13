From: "Feliix42" <Feliix42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VScodium 1.55.0 not working on darwin
Date: Tue, 13 Apr 2021 19:03:15 +0000
Message-ID: <119360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119360
X-GitHub-Login: Feliix42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
On macOS 10.14.6, the latest version of the `vscodium` package is not working. It seems that the `codium` binary is missing. It should be in `Applications/VSCodium.app/Contents`, but the directory does only contain these files:
```
[felix@tycho] $ ls Applications/VSCodium.app/Contents
_CodeSignature    Frameworks    Info.plist    MacOS    PkgInfo    Resources
```

**To Reproduce**
Run this on a darwin system:
```
nix-env -iA nixpkgs.vscodium
```

**Expected behavior**
A normal invocation of the program like `codium .` should work.

**Screenshots**
n/a

**Additional context**
Installing the package already hints towards the problem:

```
installing 'vscodium-1.55.0'
building '/nix/store/3ydfcjy3g98qfgrqqq6rvqdgqvq45bks-user-environment.drv'...
warning: skipping dangling symlink '/nix/store/qpahs85yhjaccbjff6f3vgddmi6khp5p-user-environment/bin/codium'
created 1121 symlinks in user environment
```

**Notify maintainers**
@Synthetica9 and @turion are listed as maintainers.

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.10`
 - channels(felix): `"nixpkgs-21.05pre282548.4c87cb87a2d"`
 - nixpkgs: `/Users/felix/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119360
