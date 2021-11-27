From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-boot fails to recognize keyboard input on some systems
Date: Sat, 27 Nov 2021 11:34:04 +0000
Message-ID: <143847.c980544529@nixpkgs.nixlore.dev>
In-Reply-To: <143847@nixpkgs.nixlore.dev>
References: <143847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143847#issuecomment-980544529
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of the systemd-boot on disk is the important version. There are three version comparison that come up during rebuild:

1. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L247-L252 manual version comparison to determine if we should call `bootclt ... update`.
2. `bootctl ... update` doing it's own version comparison to avoid force overwriting existing, probably working, boot partition contents.
3. systemd-boot reporting it's version, via `bootclt ... status` as `249.4` or `247` and the version of nixpkgs using a regex that can't find that value.

The first will skip updating the bootloader if the currently running copy of systemd and systemd-boot agree they're the "same" version. Systemd version comes from `bootctl --version`. Post https://github.com/NixOS/nixpkgs/pull/140046 the value compared changes from the second word to the third in `systemd 249 (249.5)` when splitting on space. Systemd-boot version comes from `bootctl ... status` and an additional regex step. https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L261 means the versions are compared as exact match strings ie `(249.4)`.

The second will avoid downgrading to an old version. This will happen if systemd-boot is version `249.4` and nixpkgs is pointed at a systemd version <`247.6`.

The third comparison is where many of the `could not find any previously installed systemd-boot` messages come from. Nixpkgs has a regex that can't match `bootctl ... status`. Either because systemd-boot is version <`247.6` resulting in a version of `247` and nixpkgs is looking for `([\d`**.**`]+[^)]*)`  or systemd-boot version >`249` resulting in a version of `249.4` and nixpkgs is looking for `(\d+)`.
