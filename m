From: "rhysmdnz" <rhysmdnz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Extra pam modules are not run on password change
Date: Wed, 19 Apr 2023 11:16:19 +0000
Message-ID: <227043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227043
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Various packages such gnome-keyring and ecryptfs provide pam modules that are designed to run after the user has changed their password as part of the pam stack. With the current nixos pam config these are never run. meaning for example the password for a users gnome keyring login keyring is not changed as part of a password change.

The nixos password pam stack uses the `sufficient` control flag with the module for changing the password.
```
password sufficient pam_unix.so nullok rescript
password optional /nix/store/1xpcadpk841r8r7nvwf2rgkjqs6rbf30-ecryptfs-111/lib/security/pam_ecryptfs.so
password optional /nix/store/7cywjkrszbhvxvv08b7nm2vi073xvnrk-gnome-keyring-42.1/lib/security/pam_gnome_keyring.so use_authtok
```
This means that after the `pam_unix` has run the stack will exit and the remaining modules, in this case ecryptfs and gnome-keyring will never run.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Login into a gnome session and open `Passwords and Secrets` observe that the login keyring is unlocked.
2. Change the users password
3. Log out and log back in again. Open `Passwords and Secrets` observe the login keyring is locked. Select unlock observe you get a prompt saying the users login password has changed.

### Expected behavior
Upon changing their password a users login keyring should be automatically updated to use the new password.

### Notify maintainers

 @NixOS/gnome  @obadz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/227043
