From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot: nixos-rebuild switch fails with non-zero exit status
Date: Sat, 23 Apr 2022 11:19:24 +0000
Message-ID: <169693.c1107454998@nixpkgs.nixlore.dev>
In-Reply-To: <169693@nixpkgs.nixlore.dev>
References: <169693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169693#issuecomment-1107454998
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced locally:
- added `options = [ "umask=0077" "dmask="0077" "fmask="0077" ]` for `/boot vfat`
- rebooted into new configuration
- rolled back systemd to 250.3 in `$PWD` to force bootloader update
- ran `sudo nixos-rebuild switch -I nixpkgs=$PWD`

Got `bootctl` update` failure. Exploring how permissions change.
