From: "aither64" <aither64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strong-only hashes in libxcrypt collide with default in shadow
Date: Tue, 09 May 2023 14:29:16 +0000
Message-ID: <230880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230880
X-GitHub-Login: aither64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
PR #220557 disabled weaker hashes in libxcrypt, but the default hash in shadow, when
`ENCRYPT_METHOD` is not set in `/etc/login.defs`, is `DES`, see https://github.com/shadow-maint/shadow/blob/0bce9c9808e6932b63a50caf537eaa528d7ed73c/libmisc/salt.c#L368

So by default `chpasswd` is now not working:
```console
[root@nixos:~]# chpasswd
Unable to generate a salt from setting "...................................................................................................", check your settings in ENCRYPT_METHOD and the corresponding configuration for your selected hash method.
```
It can be worked around by specifying the crypt method as an argument, e.g. `chpasswd -c YESCRYPT` works fine.

`gpasswd` is affected as well. `passwd` works, because there the hashing is done by PAM.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Run `chpasswd` on unstable without any arguments. `gpasswd some-group` will fail after password prompt.

### Expected behavior
`chpasswd` and `gpasswd` to work by default.

### Notify maintainers

@mweinelt

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.179, NixOS, 23.05 (Stoat), 23.05pre481752.897876e4c48`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05pre481752.897876e4c48"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/230880
