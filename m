From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Generate BLS files when GRUB is enabled
Date: Mon, 27 Jul 2020 23:16:22 +0000
Message-ID: <94038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94038
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Problem description

When using GNU GRUB the Boot Loader Specification (BLS) files - basically a text file in /boot/loader/entries for each boot option - are not generated automatically, unlike with systemd-boot. These files are used by some application to learn about boot options, most notably `systemctl kexec`.

### Possible solution

The format is described [here](https://systemd.io/BOOT_LOADER_SPECIFICATION/) and it's pretty simple. It shouldn't be too hard to change the `install-grub.pl` script to generate them: they contain the same information of a grub.cfg `menuentry`. 

Note: `systemd-boot-builder.py` implements them already and could be taken as reference.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/94038
