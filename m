From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "systemctl reboot" doesn't give programs a chance to ask to save
Date: Thu, 11 Jun 2020 19:00:58 +0000
Message-ID: <90155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90155
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I run ''systemctl reboot`` I expect any programs with open files to ask to save.
This doesn't happen, instead the system reboots immediately.
I also tried ``systemctl start reboot.target`` and ``shutdown -r now``, all with the same result.

When I open a new file in emacs, change it but don't save it, emacs will warn me when I try to shut the program down, asking to save.

**To Reproduce**
Steps to reproduce the behavior:
1. create a file in your $EDITOR
2. change it, but don't save it
3. run ``'systemctl reboot``

**Expected behavior**
The system does not yet shutdown.
$EDITOR asks if I want to save my file.

**Actual behavior**
The system shuts down immediately.


**Metadata**
- system: `"x86_64-linux"`
 - host os: `Linux 5.6.14-rt7, NixOS, 20.09.git.24285cf64fc (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.5`
 - channels(bart): `""`
 - channels(root): `"nixos-20.09pre228204.467ce5a9f45, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90155
