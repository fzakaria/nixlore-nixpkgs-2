From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: have per-user groups instead of common 'users' group
Date: Fri, 28 Oct 2022 15:25:55 +0000
Message-ID: <198296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198296
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I find the 'users' group problematic as I don't necessarily want to share files with *all* users. And, I think because of the common 'users' group, and the fact that historically(?) NixOS has been not strict enough about having dedicated service user *group*, we have lots of 700 permissions on home dirs (instead of 770 or 750) which makes sharing files also between services more difficult.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `ls -l /home`
2. `ls -l /var/lib`
3. Observe directories owned by group 'users' and several needless 700 perms that could have been 750 or 770 for easier file sharing.

### Expected behavior
Each user has a its own group, allowing easy opt-in to file sharing via group membership. Home dirs and service dirs have permissions 770 or 750 by default. (The last point can be done later, the primary issue is the owner group.)

### Additional context
How other distros behave (`useradd -m user1 && ls -ld /home/user1`):
* Ubuntu 22.04: `drwxr-x--- 2 user1 user1 4096 Oct 28 15:17 /home/user1`
* Fedora 36: `drwx------ 2 user1 user1 4096 Oct 28 15:17 /home/user1`
* Debian 11: `drwxr-xr-x 2 user1 user1 4096 Oct 28 15:17 /home/user1`
* Arch Linux: `drwx------ 2 user1 user1 4096 Oct 28 15:19 /home/user1`

So they all seem to have dedicated user group, but vary in the permission bits.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198296
