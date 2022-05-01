From: "skeleten" <skeleten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling `fprintd` prevents authentication with password in graphical applications
Date: Sun, 01 May 2022 13:22:06 +0000
Message-ID: <171136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171136
X-GitHub-Login: skeleten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When enabling `fprint` using the `services.fprintd.enable` option results in graphical applications, in particular GDM and the KDE Lockscreen only prompting for a fingerprint and no longer being able to login with the password.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable `fprint` and enroll a fingerprint
2. Try logging in with password in GDM

### Expected behavior
Login using a password (using the `pam_unix` module) should still be accepted

### Additional context
The root cause of this issue seems to be the order of modules in the generated PAM configuration files. Currently it puts the `fprint` module before the `pam_unix` module when the other way around would be more sensible. I currently get the following within my PAM config files (e.g. `/etc/pam.d/login`
```
# Authentication management.
auth sufficient /nix/store/qxm4vwif9dfry30q3x7lhvhkm0klz4n5-fprintd-1.92.0/lib/security/pam_fprintd.so
auth sufficient pam_unix.so nullok  likeauth try_first_pass
auth required pam_deny.so

# ...
```
A more sensible ordering would be like this
```
# Authentication management.
auth sufficient pam_unix.so nullok  likeauth try_first_pass
auth sufficient /nix/store/qxm4vwif9dfry30q3x7lhvhkm0klz4n5-fprintd-1.92.0/lib/security/pam_fprintd.so
auth required pam_deny.so
```
This is also documented on the [Arch-Wiki](https://wiki.archlinux.org/title/fprint#Configuration)

### Notify maintainers

No maintainers are listed in the `nixos/modules/security/pam.nix` module

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.3, NixOS, 21.11 (Porcupine)`
 - mutli-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.0pre20211206_d1aaa7e`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

I am using the `nixos-21.11` channel.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/171136
