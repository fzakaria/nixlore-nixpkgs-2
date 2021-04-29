From: "petersjt014" <petersjt014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sd-image-*: Use F2FS instead of ext4 for root FS
Date: Thu, 29 Apr 2021 07:31:49 +0000
Message-ID: <106031.c829005938@nixpkgs.nixlore.dev>
In-Reply-To: <106031@nixpkgs.nixlore.dev>
References: <106031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106031#issuecomment-829005938
X-GitHub-Login: petersjt014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested this on baremetal (rpi 3B). I had to run dd with sudo for some reason (not sure if that's related), but it boots fine. Resizes in only about a minute too.

I've noticed two problems: one, that the display goes black (as if the pi had been disconnected from the display) on an erratic interval. This could be a cable problem or something on my end or the fact that I'm undervolting, but I haven't seen it before. The second problem happens when I try to run nixos-generate-config:

````
writing /etc/nixos/hardware-configuration.nix...
write_file '/etc/nixos/hardware-configuration.nix' - sysopen: Permission denied at /run/current-system/sw/bin/nixos-generate-config line 597.
````

I got a similar error when trying to start wpa_supplicant, and while doing a few other things.

Also, nixos-rebuild fails due to a lack of space, apparently, and some other actions involving the store do the same. Installing with `nix-env -iA` works fine though.

*edit*: and now my display fails to detect it at all, so that sucks. I'll airblast the dust out of it later today, see if that helps--if not I can possibly start up ssh on it while flying blind. If I can get back into it I'll be happy to test anything anyone wants with it.
