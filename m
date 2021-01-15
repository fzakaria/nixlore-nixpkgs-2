From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ddcutil: Install udev rool to allow group-based monitor brightness setting
Date: Fri, 15 Jan 2021 06:12:21 +0000
Message-ID: <91771.c760676297@nixpkgs.nixlore.dev>
In-Reply-To: <91771@nixpkgs.nixlore.dev>
References: <91771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91771#issuecomment-760676297
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems other distros have an `i2c` group and then install a udev rule granting permission to that group. That seems fairly straightforward and implementable in nixos.

I think this would also enable folks to use `gddccontrol`/`ddccontrol` without root, by adding themselves to the `i2c` that would then exist. The group/rule could be behind `hardware.i2c.enable`, which could also add `i2c-dev` to system modules so that dependency would also be taken care of.

cc: @lovesegfault
