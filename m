From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] arm-trusted-firmware: set unfree only if hdcp.bin is used; otherwise delete it before building
Date: Thu, 26 May 2022 07:21:32 +0000
Message-ID: <174691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174691
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This minimizes the scope of a user-visible behavior change relative to 21.11, so it is worth at least considering backporting it before the release deadline.  #172160

###### Description of changes

The `unfreeIncludeHDCPBlob` parameter for `arm-trusted-firmware` was introduced as a result of [this reviewer request](https://github.com/NixOS/nixpkgs/issues/148890#issuecomment-1032002903) and ultimately merged as part of #158310.  This was part of correcting the fact that, previously, `arm-trusted-firmware` had the wrong `meta.license`.

The default value `unfreeIncludeHDCPBlob?true` causes a change in the `meta.license` field for all of the subpackages within `pkgs/misc/arm-trusted-firmware/`, and results in them needing `NIXPKGS_ALLOW_NONFREE=1`.

For Rockchip platforms this change is unavoidable; we are correcting an incorrect license declaration.

For non-Rockchip platforms the file `hdcp.bin` does not get included in the output; the blob is for a Synopsys HDCP core that is currently used only by Rockchip (although other companies could license it from Synopsys in the future).  Therefore on non-Rockchip we can delete `hdcp.bin` before building instead of changing the license.  This preserves the ability to build them without `NIXPKGS_ALLOW_NONFREE=1`.

Let's do that.

Deleting `hdcp.bin` ensures that we won't be caught by surprise if some future non-Rockchip Arm CPU licenses the same Synopsys HDCP core that Rockchip is using.

Thanks to @samueldr for [pointing out](https://github.com/NixOS/nixpkgs/pull/158310#issuecomment-1138072233) the overly-broad `NIXPKGS_ALLOW_NONFREE=1` requirement.

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/174691
base-commit: f04d78fdd2401598425af08ab14eab22b74f0d8b
