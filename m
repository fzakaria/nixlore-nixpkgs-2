From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: smbclient broken on macOS
Date: Tue, 22 Sep 2020 14:52:59 +0000
Message-ID: <98473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98473
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Looks like a reference to a dynamic library gets stuck in the binary.

**To Reproduce**

```
› nix-shell -p smbclient

[nix-shell:/private/tmp]$ smbclient
dyld: Library not loaded: /private/tmp/nix-build-samba-4.11.9.drv-0/samba-4.11.9/bin/default/source3/libpopt-samba3-cmdline-samba4.dylib
  Referenced from: /nix/store/zq9hrx9lynzzrh07dwwfk6ac4scf8ybs-samba-4.11.9/bin/smbclient
  Reason: image not found
Abort trap: 6
```

**Metadata**

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.6.0, macOS 10.15.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20200721_ff314f1`
 - channels(kirelagin): `"darwin"`
 - nixpkgs: `/Users/kirelagin/.local/lib/nixpkgs`
```

(Looks like it doesn’t understand my flakes-based setup, but it’s on top of 31827921288.)

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - smbclient
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98473
