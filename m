From: "mfsch" <mfsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth headset not working: Sap driver initialization failed.
Date: Wed, 02 Dec 2020 12:08:19 +0000
Message-ID: <103161.c737189895@nixpkgs.nixlore.dev>
In-Reply-To: <103161@nixpkgs.nixlore.dev>
References: <103161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103161#issuecomment-737189895
X-GitHub-Login: mfsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also just ran into issues with my bluetooth mouse (MX Master) which wouldn’t work anymore after some recent updates after working fine for months. I don’t know if those are related, but I’m posting it here just in case, including how I got it to work again. Apart from the `sap-server` error (which does indeed appear to be unrelated in my case), I also had an error `input-hog profile accept failed for D5:XX:XX:XX:XX:XX` in the logs. What helped in my case was to run `sudo modprobe uhid` as recommended [here](https://forums.gentoo.org/viewtopic-t-1073060-start-0.html) and [here](https://github.com/clearlinux/distribution/issues/956), and the permanent fix was adding `"uhid"` to `boot.kernelModules` in my NixOS config. Perhaps this module used to be loaded automatically? I think in my case the issue coincided with the kernel update from 5.9.10 to 5.9.11.
