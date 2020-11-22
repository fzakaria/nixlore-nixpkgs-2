From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppImage fails with fSpy
Date: Sun, 22 Nov 2020 20:06:28 +0000
Message-ID: <104614.c731839263@nixpkgs.nixlore.dev>
In-Reply-To: <104614@nixpkgs.nixlore.dev>
References: <104614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104614#issuecomment-731839263
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So on unstable, `appimage-run` gives me a result close to the one of  `wrapType`: it segfaults, but continues to run after and gives a few warnings, and then nothing happens but I don't get access to my prompt until I `Ctrl-C`, "something" is still running in the background I guess.
```
$ sudo nix-channel --update
$ nix-env -iA nixos-unstable.appimage-run
$ appimage-run fspy-1.0.3-x86_64.AppImage 
/home/me/.cache/appimage-run/2feaac484c6e124cd99239d5fc9eabad9dc15ea59077e21fb0de9ade4bd01770/squashfs-root/AppRun : ligne 102 :  8991 Segmentation fault      (core dumped)pidof appimaged 2> /dev/null
Fontconfig warning: "/etc/fonts/2.11/fonts.conf", line 5: unknown element "description"
Fontconfig error: "/etc/fonts/2.11/fonts.conf", line 5: invalid attribute 'domain'
Fontconfig warning: "/etc/fonts/conf.d/10-hinting-slight.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/20-unhint-small-vera.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/30-metric-aliases.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/40-nonlatin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/45-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/45-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/49-sansserif.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/50-user.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/51-local.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/60-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/60-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/etc/fonts/conf.d/65-nonlatin.conf", line 4: unknown element "description"
Fontconfig error: Cannot load config file from /etc/fonts/2.11/fonts.conf
^C
```
Can I give any special command? if it helps, the line 102 of the AppRun file is:
```
pidof appimaged 2>/dev/null && exit 0
```
-- EDIT --
I don't know if it helps, but when I run `appimage-run --version`, I get a "fatal" line:
```
$ appimage-run --version
fatal: realpath (GNU coreutils) 8.31
Packaged by https://NixOS.org
Copyright (C) 2019 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <https://gnu.org/licenses/gpl.html>.
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.

Written by Padraig Brady. is not executable
```-- EDIT 2 --
Hum, not sure if it's normal, but I have more generally strange errors since today, no idea if it's related:
```
$ steam-run bash
/nix/store/mbrhnpc8a5kh5pyp92hnfbnlyywp5qdx-gnupg-2.2.23/bin/gpg-connect-agent: symbol lookup error: /lib64/libc.so.6: undefined symbol: _dl_fatal_printf, version GLIBC_PRIVATE
bash-4.4$ 
```
