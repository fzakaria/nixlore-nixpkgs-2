From: "mythsunwind" <mythsunwind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepassxc: Auto-Type feature not available
Date: Wed, 05 Aug 2020 15:33:12 +0000
Message-ID: <94715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94715
X-GitHub-Login: mythsunwind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The feature to auto-type in a password is not working on 2.6.0 version of keepassxc on macOS. I also saw the issue with the a former version 2.5.x.

**To Reproduce**
Steps to reproduce the behavior:
1. Open or create a db
2. Add new entry with user and password and enable Auto-Type for this entry
3. Select new entry in list
4. Check Auto-Type tab or right click and search for Auto-Type menu item

Auto-Type tab is greyed out and disabled. No menu item.

**Expected behavior**
There should be a menu item for auto-type on the entry and also an Auto-Type tab on the bottom of keepassxc. None of them exist, even though the extension is enabled according to the debug info (see below).

**Screenshots**
https://user-images.githubusercontent.com/1278296/89432475-77254a00-d741-11ea-9ae0-3f763f8d24fa.png

**More info**
cmake contains flag to build auto-type feature with `-DWITH_XC_AUTOTYPE=ON`. I can attach full build log if needed.

**Keepassxc debug info**
KeePassXC - Version 2.6.0

Qt 5.12.7
Debugging mode is disabled.

Operating system: macOS 10.15
CPU architecture: x86_64
Kernel: darwin 19.5.0

Enabled extensions:
- Auto-Type
- Browser Integration
- SSH Agent
- KeeShare (signed and unsigned sharing)
- YubiKey
- TouchID

Cryptographic libraries:
 libgcrypt 1.8.6

**Notify maintainers**
@jonafato @turion

**Metadata**
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.5.0, macOS 10.15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.6`
 - channels(sven): `"nixpkgs-20.09pre237079.d418434d127"`
 - channels(root): `"nixpkgs-20.09pre228165.00df2371122"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94715
