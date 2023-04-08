From: "hannesg" <hannesg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails on Raspberry Pi 3 B
Date: Sat, 08 Apr 2023 21:46:46 +0000
Message-ID: <167181.c1500983215@nixpkgs.nixlore.dev>
In-Reply-To: <167181@nixpkgs.nixlore.dev>
References: <167181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167181#issuecomment-1500983215
X-GitHub-Login: hannesg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some doubts that this is related to memory constraints. I can reproduce this on my RPI 3b using this:

```
nix/store/kmh3q7kjcqh63df5zipwm651mf07zzjf-libxslt-1.1.37-bin/bin/xsltproc --nonet --stringparam serviceDirectories "$serviceDirectories" --stringparam suidHelper "$suidHelper" --stringparam apparmor "$apparmor" /nix/store/n536iaha2b8kzm7dcjiy8b4h8aijbbw6-make-system-conf.xsl /nix/store/wjzj0pyabb4nqmh72xlzdxin9p9w7h0x-dbus-1.14.4/share/dbus-1/system.conf
```
