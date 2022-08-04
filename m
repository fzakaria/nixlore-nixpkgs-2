From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd doesn't restore backlight levels
Date: Thu, 04 Aug 2022 08:18:51 +0000
Message-ID: <178345.c1204923769@nixpkgs.nixlore.dev>
In-Reply-To: <178345@nixpkgs.nixlore.dev>
References: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1204923769
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious about the behavior change of systemd/udev when systemd stage 1 is in use, I thought that `systemd-backlight@.service` ought to be activated after switching root, not even relevant to the initrd, however the reality is quite the opposite.
Moreover running `udevadm test /sys/class/backlight/intel_backlight` clearly shows the rules being evaluated correctly, but systemd is just not taking any action.
After removing `boot.initrd.kernelModules = [ "i915" ];` from my configuration, now backlight is correctly restored. The theory is now that devices initialized in the initrd is not reconsidered for udev rules evaluation after switching roots.
