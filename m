From: "jkatzmewing" <jkatzmewing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: swaylock pam authentication is broken on non-NixOS; pam.d file isn't respected
Date: Mon, 28 Jun 2021 16:19:17 +0000
Message-ID: <128523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128523
X-GitHub-Login: jkatzmewing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
As per https://github.com/nix-community/home-manager/issues/1288, except with nixpkgs on non-NixOS distros, and putting the swaylock pam.d file in /etc/pam.d doesn't help. Even with that file in place, authentication fails with

```pam_authenticate failed: unknown error (6)```

and the screen cannot be unlocked except by killing swaylock.

**To Reproduce**
1. Use nix to install nixpkgs.sway and nixpkgs.swaylock on a non-NixOS distro
2. Make sure swaylock in your shell points to the nix version, and invoke it from a terminal.
3. Attempt to unlock the screen with the correct user password. This will always fail.
4. Switch to a virtual console, log in, and kill swaylock. Switch back. Observe the pam auth error.
5. Manually copy the pam.d file to /etc/pam.d. Verify that it contains the line ```auth include login``` Relogin, or reboot if you like.
6. Repeat steps 2-4. Unlocking the screen will still fail, with no changes from before installing the pam.d file. 

**Expected behavior**
If the requisite pam.d file for swaylock is in /etc/pam.d on a non-NixOS distro, pam should respect that file and allow swaylock to be unlocked.

**Additional context**
First discovered on Ubuntu Hirsute x86-64, on a Microsoft Surface Pro 3. The versions of sway and swaylock from the Ubuntu repos work fine - I wanted to switch to the nix versions to avoid a bug with sway and Firefox. 

**Notify maintainers**
@primeos 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0-22-lowlatency, Ubuntu, 21.04 (Hirsute Hippo)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.13`
 - channels(melpomene): `"nixgl"`
 - channels(root): `"nixpkgs-21.11pre297902.e8597594274"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
- nixpkgs.swaylock
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128523
