From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] nixos-vm/tests: Refactor nixos-vm tests
Date: Fri, 04 Jun 2021 13:44:23 +0000
Message-ID: <125418.c854734644@nixpkgs.nixlore.dev>
In-Reply-To: <125418@nixpkgs.nixlore.dev>
References: <125418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125418#issuecomment-854734644
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > i don't like the VLAN class as it is now: if you instantiate it, you have a struct full of non-initialized things that are all optional, and then you need to start it.
> 
> I think the actual question would be do we want to instantiate and run the process at the same time?
> 
> At the very least, we don't do that for machines.

In some sense all the object setup and initialisation is like "setting up the computers and wiring them up in a network in a lab setting", and then `start` means actually pressing the power button of machines, where the user has legitimate interest in controlling the order/sequence.

but setting up the VLANs is a very static thing *and* goes very fast as it's a small process that returns after a sub-second, so i don't see any reason to optimize this for paralellism and i also see no sense in using VLANs that don't work yet.

As long as there is no legitimate reason to start any VM before the VLANs are started, i would put initialisation of the object and starting of the vlan process together.
