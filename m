From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Second login session immidiatly terminated
Date: Sun, 07 Jun 2020 18:24:14 +0000
Message-ID: <89757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89757
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When another user is logged in, logging as second user fails (X is started but it finishes soon after).

**To Reproduce**
Steps to reproduce the behavior:
1. Log in as user 1 into Wayland session
2. Switch user to go to login screen
3. Log in as user 2

**Expected behavior**
User 2 session starts.

**Additional context**
```
Jun 06 21:45:00 babylon5 /nix/store/wr537kjb3gkashinv79jx1fz34fjhikz-gdm-3.34.1/libexec/gdm-x-session[5079]: (WW) modeset(0): flip queue failed: Permission denied
Jun 06 21:45:00 babylon5 /nix/store/wr537kjb3gkashinv79jx1fz34fjhikz-gdm-3.34.1/libexec/gdm-x-session[5079]: (WW) modeset(0): Page flip failed: Permission denied
Jun 06 21:45:00 babylon5 /nix/store/wr537kjb3gkashinv79jx1fz34fjhikz-gdm-3.34.1/libexec/gdm-x-session[5079]: (EE) modeset(0): present flip failed
```
I would note that it worked on Arch in the same configuration of drivers.

**Notify maintainers**
 - linux: @thoughtpolice 
 - systemd (loginctl): @andir @edolstra @flokli @Mic92 

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.43, NixOS, 20.03.2059.05a32d8e771 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.5`
 - channels(root): `"nixos-20.03.2059.05a32d8e771"`
 - channels(mpiechotka): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/89757
