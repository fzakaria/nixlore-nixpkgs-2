From: "CajuM" <CajuM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: Init module Waydroid
Date: Sun, 07 Nov 2021 11:33:51 +0000
Message-ID: <141076.c962594242@nixpkgs.nixlore.dev>
In-Reply-To: <141076@nixpkgs.nixlore.dev>
References: <141076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141076#issuecomment-962594242
X-GitHub-Login: CajuM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried this module with `virtualisation.waydroid.enable = true;` but this is what I get when I try to do `sudo waydroid init`
>
> ```
> [15:12:23] Failed to load binder driver
> [15:12:23] modprobe: FATAL: Module binder_linux not found in directory /run/current-system/kernel-modules/lib/modules/5.15.0
> [15:12:23] ERROR: Binder node "binder" for waydroid not found
> [15:12:23] See also: <https://github.com/waydroid>
> Run 'waydroid log' for details.
> ```
>
> And this is the result of `sudo systemctl status waydroid-container.service`
>
> ```
> ○ waydroid-container.service - Waydroid Container
>      Loaded: loaded (/etc/systemd/system/waydroid-container.service; enabled; vendor preset: enabled)
>      Active: inactive (dead)
>   Condition: start condition failed at Sun 2021-11-07 15:12:13 IST; 1min 55s ago
>              └─ ConditionPathExists=/var/lib/waydroid/lxc/waydroid was not met
> 
> Nov 07 15:07:18 nixos systemd[1]: Condition check resulted in Waydroid Container being skipped.
> Nov 07 15:12:13 nixos systemd[1]: Condition check resulted in Waydroid Container being skipped.
> ```
The first error is caused by missing kernel modules, you can either install xanmod(`{ boot.kernelPackages = pkgs.linuxPackages_xanmod; }` in `configuration.nix`) or build your own. The second is caused by `waydroid init` having failed previously.
