From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gnome-boxes fails to install Fedora Silverblue VM
Date: Wed, 16 Nov 2022 21:33:54 +0000
Message-ID: <201555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201555
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Installing a VM in gnome-boxes using the built-in provisioning fails with a permission error. It can be manually worked around like this:
```
$ chmod +w ~/.cache/gnome-boxes/silverblue35-unattended.img
```
### Steps To Reproduce

Steps to reproduce the behavior:
1. Open gnome-boxes and click `+` in the corner to start creating a new VM.
2. Select Fedora Silverblue from the "Featured Downloads" list.
3. Accept the default choices (and maybe add user/password), continue.
4. Watch it fail to start the VM (`Failed to start Fedora Silverblue 35`).
5. Look at the Troubleshooting log, where it says at the end: `Could not open '/home/bf/.cache/gnome-boxes/silverblue35-unattended.img': Permission denied`

The `/home/bf/.cache/gnome-boxes/silverblue35-unattended.img` file has perms 444 and timestamp 1970-01-01 -- does it get copied out of a Nix store path?

### Expected behavior
Installation completes without error.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
I tried using Ubuntu VM instead, and that didn't hit this issue. So apparently the provisioning works differently for different OSs. (The Ubuntu installer failed in the end too, but *inside* the VM -- so I think it's unrelated.)

### Notify maintainers

### Metadata
NixOS 22.05.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201555
