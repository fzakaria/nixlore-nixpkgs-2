From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 3B is missing wlan0 interface
Date: Wed, 09 Feb 2022 21:03:53 +0000
Message-ID: <115652.c1034190175@nixpkgs.nixlore.dev>
In-Reply-To: <115652@nixpkgs.nixlore.dev>
References: <115652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115652#issuecomment-1034190175
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for confirming, @bachp. That was what I was suspecting.

I also would be in favor of removing `enableRedistributableFirmware` from `enableRedistributableFirmware`, PR coming up next...

\edit: maybe that's not so easy -- the raspberrypiWirelessFirmware package contains firmware files

- brcmfmac43430
- brcmfmac43436
- brcmfmac43455
- brcmfmac43456

but the linux-firmware package does not (yet?) contain brcmfmac43456 and brcmfmac43436 firmware, AFAICS.
