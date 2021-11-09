From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Avoid lots of empty lines in /etc/pam.d/ files
Date: Tue, 09 Nov 2021 23:59:04 +0000
Message-ID: <145286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145286
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Basically redo #18580 after it was reverted in #18710.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `cat` any file in /etc/pam.d/

### Expected behavior

The non-empty lines should be separated by at most one empty line.

### Example

```console
$ cat /etc/pam.d/cups 
# Account management.
account required pam_unix.so






# Authentication management.











auth sufficient pam_unix.so   likeauth try_first_pass




auth required pam_deny.so

# Password management.
password sufficient pam_unix.so nullok sha512







# Session management.
session required pam_env.so conffile=/nix/store/0iliy98dpm3kcmmqxd7dzg0kmv7ksqyz-pam-environment readenv=0

session required pam_unix.so


















```

### Additional context
Add any other context about the problem here.

### Notify maintainers

@bjornfor Would you be interested?

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.05.4044.e74894146a4 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.05.4044.e74894146a4, home-manager-21.05"`
 - channels(victor): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145286
