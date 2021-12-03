From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd-boot fails to recognize keyboard input on some systems
Date: Fri, 03 Dec 2021 02:06:47 +0000
Message-ID: <143847.c985153940@nixpkgs.nixlore.dev>
In-Reply-To: <143847@nixpkgs.nixlore.dev>
References: <143847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143847#issuecomment-985153940
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current reliance on `bootctl` to install and update the boot loader is the disconnect. From the store we can know it's a different bootloader than was built (different patch set/version) but `bootctl` just sees v249.5 on disk in the boot partition and v249.5 initiating an  "update". `bootctl` chosing to noop in that case makes sense outside nixos. (*for normal users that don't normally update to the same version)

In retrospect waiting for v249.6 to be tagged and released upstream (it is now, v249.7 is tagged) should have avoided the problems Ivar and doronbehar encountered since bootctl would have seen a version increase and installed a new bios during the update call. ('course we didn't know long the .6 release would take and I wouldn't have found the bug in `--install-bootloader` without this issue)
