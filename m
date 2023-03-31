From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Fri, 31 Mar 2023 23:29:20 +0000
Message-ID: <167181.c1492718994@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1492718994
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm hitting this issue with a Raspberry Pi Zero 2 W that has 512MB and 2GB swap.   Rebuilding pushes into swap territory and `xsltproc` seg fault/core dumps on random derivations...

```
building '/nix/store/4h1r3qkis4ch0vprrgvdy6hxhrn3041y-dbus-1.drv'...
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 8:     9 Segmentation fault      (core dumped) xsltproc --nonet --stringparam serviceDirectories "$serviceDirectories" --stringparam suidHelper "$suidHelper" --stringparam apparmor "$apparmor" /nix/store/n536iaha2b8kzm7dcjiy8b4h8aijbbw6-make-system-conf.xsl /nix/store/wjzj0pyabb4nqmh72xlzdxin9p9w7h0x-dbus-1.14.4/share/dbus-1/system.conf > $out/system.conf
```

> reduce jobs and buildCores

`NIX_BUILD_CORES=1 sudo nixos-rebuild switch` did not help with the issue...  I'm going to try switching the SD card to a RPi4 w/ 8GB ram to see if I can get a build on that.
