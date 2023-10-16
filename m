From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd static ipv6 does does not work
Date: Mon, 16 Oct 2023 13:14:36 +0000
Message-ID: <97127.c1764462432@nixpkgs.nixlore.dev>
In-Reply-To: <97127@nixpkgs.nixlore.dev>
References: <97127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97127#issuecomment-1764462432
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It appears to be impossible to configure static IPv6 for the inird.

This, unfortunately, is still the case in 2023 for the old scripted initrd.
At least out of the box.

You could in theory `ip addr add` or whatever manually to `boot.initrd.preLVMCommands`, but this is terrible UX-wise.

Some distributions seem to provide an additional `ipv6=` kernel parameter besides `ip=` specifically for IPv6.

There is, however, a different solution in NixOS already: `boot.initrd.systemd.enable`
It's an alternative to our old scripted initrd and ships `systemd-networkd`, which allows for much better IP configuration -- including IPv6. 

Closing (and sorry for leaving this issue a bit over 3 years open without a response).
