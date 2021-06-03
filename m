From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some firmware packages timestamped with 1980 in iso_minimal
Date: Thu, 03 Jun 2021 07:29:31 +0000
Message-ID: <125380.c853645738@nixpkgs.nixlore.dev>
In-Reply-To: <125380@nixpkgs.nixlore.dev>
References: <125380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125380#issuecomment-853645738
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This leaves mode and timestamps for regular files, plus symlink contents changing, device major/minor changes etc.

Indeed looking at the mounted squashfs it seems there are inconsistent timestamps in there. Weird that I didn't see them in `meld` earlier - perhaps they got lost in the [sea of `dangling symlink` warnings](https://gitlab.gnome.org/GNOME/meld/-/issues/585).

All those timestamps seem to be in /nix/store/qcpdgqki4y0mi015dkh4ahgsrfbsf3hs-firmware-linux-nonfree-2021-05-11, /nix/store/srjp3lv3qfand8pwsj8np32yw1q4f7ms-intel2200BGFirmware-3.1 and /nix/store/xmp5w9p9jb4r2nq8sa1wyc33s6ymq198-zd1211-firmware-1.5, see [diffoscope.txt](https://github.com/NixOS/nixpkgs/files/6589714/diffoscope.txt).

These correspond to `firmwareLinuxNonfree`, `intel2200BGFirmware` and `zd1211fw` respectively, though `nix-build --check` doesn't indicate any problems. I'll dig more later today, unless somebody beats me to it ;)
