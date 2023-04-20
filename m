From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update transitive-broken.yaml
Date: Thu, 20 Apr 2023 22:03:41 +0000
Message-ID: <226897.c1516998178@nixpkgs.nixlore.dev>
In-Reply-To: <226897@nixpkgs.nixlore.dev>
References: <226897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226897#issuecomment-1516998178
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have trouble reproducing what you are talking about. Are you on the master branch?
I can’t find any mentions of storable-record 0.0.6. We currently ship storable-record 0.0.7 which is the version in stackage lts.

Instead, I looked at a random of those packages, lapack and noticed it fails because the tests of storablevector is broken by a restrictive upper bound on bytestring. I fixed that and that fixed at least lapack, hyper, comfort-array and comfort-array-shape. I haven’t looked at all packages you listed.

You can be notified about compilation failures by entering yourself into the maintainer list here:

https://github.com/NixOS/nixpkgs/blob/98dc2474f769426e1c331d17b73a729458bfd862/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml#L139

You will then be pinged by us when we post a report like e.g. this: https://github.com/cdepillabout/nix-haskell-updates-status
