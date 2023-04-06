From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alterx: init at 0.0.1
Date: Thu, 06 Apr 2023 15:23:49 +0000
Message-ID: <224645.c1499247297@nixpkgs.nixlore.dev>
In-Reply-To: <224645@nixpkgs.nixlore.dev>
References: <224645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224645#issuecomment-1499247297
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tarunKoyalwar thanks for chiming in!
You seem to be part of the @projectdiscovery org :)

This wasn't really a critique or anything.
Most updaters are just inherently incompatible with nix/nixpkgs.
I personally don't expect software to care how nixpkgs does stuff -- like at all.

But just to clarify: `/nix/store` is read-only, even with `sudo`/as `root`.

Some programs do however provide a compile flag to disable their updater (or replace it with a message like "_Installed via package manager; consult your package manager instead_").

Which is really handy for package managers, as you would usually not want to allow a package installed via a package manager to circumvent the very same package manager.
As it would undermine a lot of the reasons why one prefers to use a package manager in the first place.

And in the nixpkgs world, updaters are essentially guaranteed to be not working/broken anyway.
So that's in no way specific to @projectdiscovery^^

See for example https://github.com/NixOS/nixpkgs/pull/34127

It kinda depends on the pkgs maintainer here in nixpkgs for each package if they decide to manually patch-out updater.
At least that's my impression. I couldn't really find any discussions about this in the past https://github.com/NixOS/nixpkgs/pull/222269#pullrequestreview-1349673423
