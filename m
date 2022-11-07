From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plymouth: don't start Plymouth on config switch
Date: Mon, 07 Nov 2022 22:44:56 +0000
Message-ID: <199784.c1306327602@nixpkgs.nixlore.dev>
In-Reply-To: <199784@nixpkgs.nixlore.dev>
References: <199784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199784#issuecomment-1306327602
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using the `nixos/modules/system/boot/plymouth.nix` module from `nixos-unstable`, but looking at the diff, that shouldn't make a difference. I also have `boot.initrd.systemd.enable = true`. I'm using GDM+GNOME, which I mention because `nixos/modules/services/x11/display-managers/gdm.nix` mentions `plymouth-start.service`.

```
$ systemd-analyze blame | grep plymouth
   15ms plymouth-start.service
   11ms plymouth-read-write.service
    8ms plymouth-quit-wait.service
```
