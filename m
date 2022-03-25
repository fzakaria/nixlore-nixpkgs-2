From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub: 2.0.4 -> 2.0.6-rc1
Date: Fri, 25 Mar 2022 20:28:45 +0000
Message-ID: <115310.c1079410486@nixpkgs.nixlore.dev>
In-Reply-To: <115310@nixpkgs.nixlore.dev>
References: <115310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115310#issuecomment-1079410486
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>A thought occurs: if NixOS configured grub installations to use their own, per-installation module files directory, this issue would not have happened. Although I would have also been left unknowingly booting an older grub version, but uh... that honestly doesn't really affect me at all, although it would some others.

Things get more complicated. They *do* get put into a subdirectory if the bootloader is given an id. But not all of the files. Last time I looked at this it was because of how much of the grub-install we were doing by hand, and not precisely how it's done by grub proper. This is further shown with issues that indicate we in fact, can't, support systemd-recommend ESP-mount configurations because of how our grub installer works. This in turn makes things like extending our grub with a signed-shim more complicated than it needs to be too.
