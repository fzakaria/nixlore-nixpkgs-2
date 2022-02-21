From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Modprobe options in stage-1
Date: Mon, 21 Feb 2022 14:29:34 +0000
Message-ID: <157839.c1046939174@nixpkgs.nixlore.dev>
In-Reply-To: <157839@nixpkgs.nixlore.dev>
References: <157839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157839#issuecomment-1046939174
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke my setup too (boots fine with 6253a1f6236, fails to boot with 82f2d81b226).
Keyboard drivers are working fine, but I it fails to mount the root partition after entering the encryption passwords:
```
An error occured in stage 1 of the boot process, which must mount the
root filesystem on `/mnt-root' and then start stage 2.  Press one
of the following keys:

  r) to reboot immediately
  *) to ignore the error and continue
```

I tried re-adding
```ruby
boot.extraModprobeConfig = "options firmware_class path=${config.hardware.firmware}/lib/firmware";
environment.etc."modprobe.d/firmware.conf".enable = false;
```
to my config but that didn’t help.
