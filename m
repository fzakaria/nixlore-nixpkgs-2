From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Wed, 18 Sep 2024 20:34:14 +0000
Message-ID: <180872.c2359355734@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-2359355734
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a simple setup on one of my `NixOS` machines that run from `nixpkgs/master`:

1. `configuration.nix` contained `networking.wireless.enable = true;`
2. `/etc/wpa_supplcant.conf` contained a single static network set up: `network={ssid=...,psk=...}`

Today after the reboot I found that my `wifi` is completely broken.

The contents of `/etc/wpa_supplicant.conf` is now just `pmf=1 bgscan="simple:30:-70:3600"` which fails to connect to any networks.

I suspect that commit 89eb93dc3ffda68535d6ee51a7825f1de31ae658 `nixos/wireless: link config to /etc by default` now clobbers user's config.

From what I can see:
- The contents of my original `/etc/wpa_supplicant.conf` just disappeared and booting to the previous generations would not get the `wifi` working. The file is not on dusk anymore.
- `nixos-rebuild switch` did not complain about potential data loss and generation of guaranteed to be invalid config (yes? or there are cases when this new config could work?)

Did I get it right? Or something else clobbered my config? If it's indeed the commit 89eb93dc3ffda68535d6ee51a7825f1de31ae658 is there a chance to get a failsafe assert to be added so that users would not lose their network setup after an upgrade?
