From: "romatthe" <romatthe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia drivers with linuxPackages_latest
Date: Sat, 18 Mar 2023 21:29:17 +0000
Message-ID: <221035.c1474998950@nixpkgs.nixlore.dev>
In-Reply-To: <221035@nixpkgs.nixlore.dev>
References: <221035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221035#issuecomment-1474998950
X-GitHub-Login: romatthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kiskae Apologies for the ping, I saw you recently submitted patches for the `ibt` issue with kernel 6.2 and a patch for the legacy 470 driver, so I wondered if you had any idea what could be causing our issue here.

For the record, it looks like I can't build any of the drivers on stable atm. I tried `525`, `520`, `515` and `470`. All failed to build on my machines on the latest commit on the stable `nixos-22.11` branch. I *was* able to build `nvidia_x11_legacy470` by applying the patch you recently submitted, but that's it.

One thing that I found curious is that my build failures on the `520` driver are because of a non-existing `override_edid` member, and the patch for `470` specifically puts access of the `override_edid` member behind a `#if LINUX_VERSION_CODE < KERNEL_VERSION(6, 2, 0)`. But on the other hand, the patch clearly mentions being for the `470` driver series.

Sorry if what I'm trying to say is confusing.

(I'm assuming the `objtool` errors is not something we can do anything about right now in nixpkgs.)
