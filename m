From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PAM service configuration blocks `login` for AD users
Date: Fri, 25 Jun 2021 15:45:18 +0000
Message-ID: <128116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128116
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using krb5 together with samba & winbind for login in an AD, login works everywhere except `login`. So `su` or `sshd` for example work just fine. However, when `login` is used (either through the binary in the shell or through a tty or display manager), I get:

```
Password:
You have been logged on using cached credentials.

Login incorrect
```

Up on further inspection, I noticed a difference in the respective pam service files. Most of these files have 

```pam
auth sufficient pam_unix.so   likeauth try_first_pass
```
with one notable difference: `/etc/pam.d/login` has

```pam
auth required pam_unix.so nullok  likeauth
```
If I change the `required` in `/etc/pam.d/login` by `sufficient`, I can login to AD accounts without problem even using `login` or `tty`.

**To Reproduce**
Steps to reproduce the behavior:
(It's not realistically possible to reproduce the full setup)
1. Setup an AD with krb5, samba (+winbind) and a custom pam winbind service
````nix
security.pam.services = {
  login.makeHomeDir = true;
  sshd.makeHomeDir = true;
  su.makeHomeDir = true;
  winbind.text = ''
    auth sufficient ${pkgs.samba4Full}/lib/security/pam_winbind.so
    account sufficient ${pkgs.samba4Full}/lib/security/pam_winbind.so
    password sufficient ${pkgs.samba4Full}/lib/security/pam_winbind.so
    session sufficient ${pkgs.samba4Full}/lib/security/pam_winbind.so
  '';
};
````

**Expected behavior**
Login works for AD users with `su`, `sshd` and `login` all the same.

**Additional Notes**

I'm by no means an expert in the domain of _domains_. What I however wonder is, how others solved this issue when integrating NixOS machines in an AD.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.11, NixOS, 21.05.20210620.6613a30 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.05.1076.bad3ccd099e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128116
