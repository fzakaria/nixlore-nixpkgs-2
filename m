From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [WIP]: initrd: Use systemd
Date: Sun, 13 Mar 2022 16:32:38 +0000
Message-ID: <120015.c1066136866@nixpkgs.nixlore.dev>
In-Reply-To: <120015@nixpkgs.nixlore.dev>
References: <120015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120015#issuecomment-1066136866
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr That does also look like quite an improvement. The usage of https://github.com/torvalds/linux/blob/master/usr/gen_init_cpio.c is nice, it has a better interface than `cpio` and would avoid the use of proot in my changes. I might look into integrating gen_init_cpio.c into my changes.

Determining which files need to go on the initrd is better in @ElvishJerricco's branch and the additional changes in mine. Instead of specifying each package (or file) that needs to go on the initrd, it can find the dependencies of files and only include those. So, instead of including the full systemd package, it'll only include the files that `${systemd}/lib/systemd/systemd` refers to. It does this recursively. @ElvishJerricco did this using patch_elf. It results in a smaller initrd.

I also added that it would look for `/nix/store/XXXXX...` paths in other (non-ELF) files. That means that whenever a config file (like systemd service files) refer to an executable, those executables (and all of their .so dependencies) are included in the initrd automatically. Any implicit dependencies do need to be added manually. I think this would help with other NixOS modules that need to add something to initrd: only define a systemd service file and it should have most of the dependencies available.

---

Today I worked on refactoring the NixOS systemd module so that it will be easier to reuse unit configuration for initrd's systemd. See https://github.com/NixOS/nixpkgs/pull/164016

I think next up is looking for a way to make this PR compatible with `extraUtilsCommands`, `postDeviceCommands` and `postMountCommands`.

---

@dasJ gave some feedback on Matrix (btw, stage1-systemd room there is very appropriate for this PR: https://matrix.to/#/#stage1systemd:helsinki-systems.de). I revise my above comment: the next step is making sure systemd can be used as an option instead of a replacement of stage-1.nix.
