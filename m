From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ksm: rewrite using systemd-tmpfiles
Date: Fri, 26 Feb 2021 17:32:29 +0000
Message-ID: <114464.c786787772@nixpkgs.nixlore.dev>
In-Reply-To: <114464@nixpkgs.nixlore.dev>
References: <114464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114464#issuecomment-786787772
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would moving this to tmpfiles fix the problem?

It changes nothing in this regard, but I don't think there is a problem to begin with, at least not anymore. I don't see why `/sys/kernel/mm/ksm/` shouldn't be available as soon as the kernel is executed.

Try building a system with:
```
boot.initrd.preDeviceCommands = ''
 echo 1 > /sys/kernel/mm/ksm/run; cat /sys/kernel/mm/ksm/run
'';
```
this runs in stage 1, before udev is even started and succeeds.

Btw, I stole the tmpfiles rule from https://wiki.archlinux.org/index.php/QEMU#Enabling_KSM.
