From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make QMK actually work as per the official documentation
Date: Sat, 24 Jul 2021 22:35:14 +0000
Message-ID: <130847.c886118894@nixpkgs.nixlore.dev>
In-Reply-To: <130847@nixpkgs.nixlore.dev>
References: <130847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130847#issuecomment-886118894
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This stands out as being an odd and fragile change, why would you not just use the existing nixpkgs cross-compile infrastructure by building `pkgsCross.avr.qmk` and so on instead?

EDIT: the answer from a quick glance appears to be because qmk has reinvented nix-shell and make or something for forking/modifying/recompiling it. Not sure how to feel about that but it feels... wrong for nixpkgs, kinda like using rustup on nixos?
It feels like this should be a new package almost, like there should be a distinction between `pkgs.qmk` the firmware application and `pkgs.qmk` the "configurator and builder" cli tool? If I understand correctly, this PR is removing the former and replacing it with the latter?
