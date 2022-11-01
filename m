From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS containers ignore macAddress settings for virtual interfaces if systemd is not used
Date: Tue, 01 Nov 2022 11:21:49 +0000
Message-ID: <198636.c1298377282@nixpkgs.nixlore.dev>
In-Reply-To: <198636@nixpkgs.nixlore.dev>
References: <198636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198636#issuecomment-1298377282
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If systemd-networkd is disabled, MAC addresses are set up using systemd `.link` units. These files are interpreted and acted upon by udev, which is disabled in a NixOS container because there is no hardware to setup.

With the MAC being a hardware identifier I'm not even sure this is a bug, or why would someone care about this in a container. Anyway, If you really want to I think you can do this manually in `networking.localCommands`.
