From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] nixos/wireless: make wireless.interfaces mandatory
Date: Mon, 07 Jun 2021 14:46:45 +0000
Message-ID: <125917.c856000426@nixpkgs.nixlore.dev>
In-Reply-To: <125917@nixpkgs.nixlore.dev>
References: <125917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125917#issuecomment-856000426
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened  https://github.com/NixOS/nixpkgs/pull/126075 to revert the change and make the assertion a warning.

>  I don’t necessarily know about or want to specify the interfaces I want wireless on.

Me too, the problem is wpa_supplicant isn't designed to work this way. This requires a hack (looping over `/sys/class/net` devices) , but it fails if the cards are not yet initialised. This wouldn't be much of an issue if we could automatically retry once the card is ready, however we can't restart the service from a udev rule because of a deadlock with systemd-udev-settle.

I think there really is no way around this. The proper solution would be to poll udev for a wireless card, either by patching wpa_supplicant or from the script `preStart` (I don't know if it's possible using `udevadm` only), but it's a lot of work.

>  I don’t think it is such a good idea to casually remove the feature of detecting interfaces.

It has a high chance of failure that leaves users without a network. On my machines wpa_supplicant failed to start consistently.
This is the motivation for hard failure.
