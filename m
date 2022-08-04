From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd doesn't restore backlight levels
Date: Thu, 04 Aug 2022 02:57:21 +0000
Message-ID: <178345.c1204698719@nixpkgs.nixlore.dev>
In-Reply-To: <178345@nixpkgs.nixlore.dev>
References: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1204698719
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not look like a hardware-specific or even driver issue. On my machine `systemd-backlight@backlight:intel_backlight.service` is not even active, but manually starting it works. In short there is a udev rule shipped by systemd in `/run/current-system/sw/lib/udev/rules.d/99-systemd.rules` saying
```
SUBSYSTEM=="backlight", TAG+="systemd", IMPORT{builtin}="path_id", ENV{SYSTEMD_WANTS}+="systemd-backlight@backlight:$name.service"
```
And it should bring these units up.
