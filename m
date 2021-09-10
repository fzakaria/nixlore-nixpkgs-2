From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: enp5s0 became eth0 with no warning after kernel version bump; network config disrupted
Date: Fri, 10 Sep 2021 21:23:58 +0000
Message-ID: <137316.c917221039@nixpkgs.nixlore.dev>
In-Reply-To: <137316@nixpkgs.nixlore.dev>
References: <137316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137316#issuecomment-917221039
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linux kernel has always followed the traditional naming scheme: eth0, eth1, wlan0, etc. What's responsible for the so called "predictable" naming scheme (like enp5s0) is systemd, so I'd say this is a bug in either systemd or the way we configure it in NixOS.  If would help tracking this down if you could tell us what `nixos-version` in the last good and first bad generation.

By the way, if you have been setting static routes or addresses, the best way to make the configuration robust is assigning a custom name to the interfaces you need by matching the MAC address, as you suggested. This [chapter](https://nixos.org/manual/nixos/stable/#sec-custom-ifnames) of the NixOS manual shows how.
