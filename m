From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt applications use Windows style regardless of style selected in KDE settings
Date: Mon, 12 Oct 2020 04:42:23 +0000
Message-ID: <98268.c706855440@nixpkgs.nixlore.dev>
In-Reply-To: <98268@nixpkgs.nixlore.dev>
References: <98268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98268#issuecomment-706855440
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may be relevant that, for some reason, my KDE programs like `plasmashell` or `kate` are linking against Qt 5.14.2 libraries, while `keepassxc` and `qjackctl` are linking against Qt 5.15.0 libraries. The `breeze-qt5` package is built under the plasma set of packages and also links against Qt 5.14.2 libraries.

EDIT:

I just confirmed that with `nix-shell -p 'libsForQt514.callPackage pkgs/applications/misc/keepassx/community.nix {}'` (from my `nixpkgs` checkout) I can build KeePassXC against the same Qt5 version as Plasma and then the Breeze style works again.

But I need to move up to the very latest `nixos-unstable` and double-check all this. I've also got my eye on [this commit](https://github.com/NixOS/nixpkgs/pull/98657/commits/850928102a5b9396cdbcb8586f8adc84a77f52fe) which is newer than this issue.

EDIT2:

That commit isn't in `nixos-unstable` yet, so I'm going to wait for the next Hydra build and then investigate things again.
