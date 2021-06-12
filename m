From: "adaszko" <adaszko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.isgx: init at 2.11
Date: Sat, 12 Jun 2021 08:52:51 +0000
Message-ID: <109013.c860023432@nixpkgs.nixlore.dev>
In-Reply-To: <109013@nixpkgs.nixlore.dev>
References: <109013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109013#issuecomment-860023432
X-GitHub-Login: adaszko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kernel module loads up fine for me with `insmod`: `/root/.nix-profile/lib/modules/5.10.40/kernel/drivers/intel/sgx/isgx.ko` but doesn't autoload on boot, even though I have `boot.kernelModules = [ "isgx" ];` in `/etc/nixos/configuration.nix`.  It errors during boot:

```
% journalctl -b | grep sgx
Jun 12 10:48:09 pierun systemd-modules-load[1647]: Failed to find module 'isgx'
```
