From: "t1lde" <t1lde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Simpler ZFS/ZED enableMail setup
Date: Mon, 02 Aug 2021 21:26:57 +0000
Message-ID: <132464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132464
X-GitHub-Login: t1lde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The setup to enable ZED email alerts for ZFS is pretty annoying with non-obvious steps.

How the current config went for me:

- set `services.zfs.zed.enableMail = true`
- get error message from nixos-rebuild: `to allow zed to send emails, zfs needs to be configured to email this...`
- try and find whether there is a `services.zfs.package` option, or similar - `boot.zfs.package` was a red herring
- finally realizing I needed to set an overlay due to implicit usage of `pkgs.zfs`  by `supportedFilesystems = [ "zfs" ]`

### An alternative I'd prefer

Could we not have a `services.zfs.package` option or something, with a more directly configurable zfs package? 

I respect that there may be complicated parts, especially given tight coupling with boot/kernel/other things so it may not be so easy - but this honestly had me scratching my head for a while this evening, so I thought I'd raise an issue. 
Documentation or more clarity in the error message may have helped me out here.

Thanks :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132464
