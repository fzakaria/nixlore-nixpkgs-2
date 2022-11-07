From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hledger_1_27_1 doesn't build
Date: Mon, 07 Nov 2022 11:01:26 +0000
Message-ID: <200000.c1305437637@nixpkgs.nixlore.dev>
In-Reply-To: <200000@nixpkgs.nixlore.dev>
References: <200000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200000#issuecomment-1305437637
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DamienCassou Thanks for submitting this, but we generally don't guarantee that the `foo_X_Y_Z` packages build in the Haskell package set.  We don't consider it a bug when they don't build.

They are there for the convenience of end-users, but there are no guarantees that they build or that their dependencies are setup correctly.

Although we do accept PRs getting these packages building if you'd like to get it working and send one.  Here's the sort of override you'll likely have to add:

https://github.com/NixOS/nixpkgs/blob/ad83bff0088bcefd621fcf16b0db5d34f0cebf1c/pkgs/development/haskell-modules/configuration-common.nix#L1580-L1585

https://github.com/NixOS/nixpkgs/issues/190542 is slightly related.
