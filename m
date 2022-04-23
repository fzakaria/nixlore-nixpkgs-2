From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Sat, 23 Apr 2022 11:51:28 +0000
Message-ID: <169693.c1107458855@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1107458855
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Boot permissions ended up being a distraction.

The real cause of failure is an attempt to downgrade the boot loader: `Skipping "/boot/EFI/BOOT/BOOTAA64.EFI", since a newer boot loader version exists already.`. Happens on vanilla system when I try to downgrade systemd from `250.4` to `250.3`.

# How it fails
`switch-to-configuration` calls `systemd-boot-builder.py` considers `bootctl` error a fatal error: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L246-L267

The error message comes from `bootctl` binary itself when there is a version mismatch: https://github.com/systemd/systemd/blob/main/src/boot/bootctl.c#L816
