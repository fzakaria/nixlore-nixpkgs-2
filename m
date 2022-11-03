From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS containers ignore macAddress settings for virtual interfaces if systemd is not used
Date: Thu, 03 Nov 2022 12:55:36 +0000
Message-ID: <198636.c1302055917@nixpkgs.nixlore.dev>
In-Reply-To: <198636@nixpkgs.nixlore.dev>
References: <198636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198636#issuecomment-1302055917
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If systemd-networkd is disabled, MAC addresses are set up using systemd `.link` units. These files are interpreted and acted upon by udev, which is disabled in a NixOS container because there is no hardware to setup.

I don't see why we couldn't have some udev running inside the container. I mean, sure, we don't need to load firmware, but being able to react on `.link` files sounds like something we should do.

> With the MAC being a hardware identifier I'm not even sure this is a bug, or why would someone care about this in a container. Anyway, If you really want to I think you can do this manually in `networking.localCommands`.

Please don't. As described in the following comments, a stable MAC makes sense, so you get stable EUI-64 addresses via SLAAC. I don't think hacking this via an imperative `networking.localCommands` should be the way to go, but declaratively via udev.
