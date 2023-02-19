From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: Use the root= cmdline option
Date: Sun, 19 Feb 2023 15:52:37 +0000
Message-ID: <217171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217171
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is typical in other distros (and expected by systemd in initrd; borderline required) to specify the root file system details in the `root=`, `rootfstype=` and `rootflags=` cmdline parameters. There is some friction between NixOS and systemd-initrd on this matter, mainly due to `systemd-fstab-generator` employing separate code paths for `/etc/fstab` and `root=` with differing feature sets.

- `root=` gets special unit treatment regarding `initrd-root-device.target` and `initrd-root-fs.target`
- `fstab` gets the full suite of `x-*` options that `systemd-fstab-generator` implements, while `root=` only gets some of them

I think resolving this would be for the best, though that will likely require upstream changes to really do it properly. If we could also port this into the scripted initrd, I think that would be beneficial.

I have a half-baked [commit here](https://github.com/ElvishJerricco/nixpkgs/commit/fb642fa688021cdce2c0b4fc3c71fd4706126e87) (from before that makefs patch was released), though obviously this doesn't address scripted initrd at all.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217171
