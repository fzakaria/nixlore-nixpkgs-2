From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reach back to upstream on .pc file breakage from systemd/systemd#17009
Date: Fri, 01 Jan 2021 16:12:49 +0000
Message-ID: <106351.c753334142@nixpkgs.nixlore.dev>
In-Reply-To: <106351@nixpkgs.nixlore.dev>
References: <106351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106351#issuecomment-753334142
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The specific issue in question is caused by: https://gitlab.gnome.org/GNOME/tracker/-/blob/master/meson.build#L217-218

It sets `prefix` but because `systemd.pc` doesn't interpolate `prefix` anymore not much interesting happens and it tries to install the unit files in `/usr/lib/systemd` as a result.

But to be honest the `systemd.pc` file was lying before as the source-code of `systemd` hardcodes `/usr/lib` by default anyway. And things mostly worked by luck. 

In the old scenario:

`prefix=$out`

This caused the systemd unit to be installed in `$out/lib/systemd/system/blah.service`

This then gets added to `systemd.packages = [ pkgs.blah ]` in the NixOS module system

This then gets exposed as `/etc/systemd/system/blah.service` on the actual NixOS system.

and systemd happens to look both in in `/usr/lib/systemd`  and `/etc/systemd` (both hardcoded) and thus everything works kind of by accident.

All of this is a bit of a hack as systemd wasn't looking in `$prefix` to begin with but in `/usr/lib` (and it can't; as it's different per package). it was looking in `/etc/systemd` instead, which we synthesize on the spot.


Question now is; how many of the upstream packages that make use of `system.packages` actually utilise the `systemd.pc` file? Or do they just install in `$out/lib/systemd/system` ? (These: https://github.com/NixOS/nixpkgs/search?q=systemd.packages+%3D)


We could configure our systemd package to not generate the `systemd.pc` file at all by setting `-Dpkgconfigdatadir=no` and then we can deal with the fallout   as the `systemd.pc` file is kind of nonsensical for our purpose anyway.

Other option is to set `DESTDIR=$out` on the packages that do depend on systemd's `pkgconfig` file. Though this might require a bit more hacking.

Similarly; we should probably patch away `sd-path.c` out of the source code as the paths it provides also make no sense on NixOS. This is a scenario where I think we should bite the bullet and adapt our fork; as the upstream change is just making things more consistent with reality.
