From: "ralsei" <ralsei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keyctl_read_alloc: permission denied
Date: Fri, 21 Aug 2020 20:11:56 +0000
Message-ID: <95928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95928
X-GitHub-Login: ralsei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`keyctl` from the `keyutils` package is unable to read from the user session, even as root.

**To Reproduce**
```
~
λ keyctl add user test payload @u
736202180
~
λ keyctl show @u
Keyring
 466901436 --alswrv   1000 65534  keyring: _uid.1000
 736202180 --alswrv   1000   100   \_ user: test
~
λ keyctl read 736202180
keyctl_read_alloc: Permission denied
~
λ sudo keyctl read 736202180
keyctl_read_alloc: Permission denied
```
This is very similar to an [old systemd bug](https://github.com/systemd/systemd/issues/5522). Replacing `@u` with `@s` here functions fine.

**Expected behavior**
`keyctl read <id>` should... read the data at the given ID.

**Metadata**
```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.58, NixOS, 20.03.2806.cb1996818ed (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2806.cb1996818ed, nixos-hardware, nixos-unstable-20.09pre239139.a19e16756b6"`
 - channels(hazel): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95928
