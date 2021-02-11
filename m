From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos rpi bootloader: install files for raspberry pi 4 (rpi4)
Date: Thu, 11 Feb 2021 06:12:16 +0000
Message-ID: <112677.c777224700@nixpkgs.nixlore.dev>
In-Reply-To: <112677@nixpkgs.nixlore.dev>
References: <112677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112677#issuecomment-777224700
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I've now tested this by:
* removing all other pi-related commits from my nixpkgs
* cherry-picking this commit (27b6d45)
* re-deploying my rpi4 system
* sshing in, `cd /boot; rm -rf *`
* `sudo /run/current-system/bin/switch-to-configuration switch`
* `sudo reboot`

And the system came back correctly. This rpi4 system boot config looks like this:

```nix
    boot = {
      loader.grub.enable = false;
      loader.raspberryPi.enable = true;
      loader.raspberryPi.version = 4;
      loader.raspberryPi.uboot.enable = true;
      loader.raspberryPi.uboot.configurationLimit = 5;
      # ...
    };
```
