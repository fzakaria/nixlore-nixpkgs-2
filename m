From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd tooling does not pull in .link files defined packages
Date: Wed, 02 Dec 2020 22:59:50 +0000
Message-ID: <105689.c737547242@nixpkgs.nixlore.dev>
In-Reply-To: <105689@nixpkgs.nixlore.dev>
References: <105689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105689#issuecomment-737547242
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit more complicated than that unfortunately - The links are managed inside `systemd.network.units` (see at the bottom of nixos/modules/system/boot/networkd.nix).

I'm not sure how well this will compose with "finding `.link` files from other packages.

Highlighting @dasJ  due to https://github.com/NixOS/nixpkgs/pull/93073 for opinions ;-)

You could manually
