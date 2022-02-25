From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `emacsPackages.map` fails due to hash mismatch
Date: Fri, 25 Feb 2022 18:20:41 +0000
Message-ID: <161544.c1051087303@nixpkgs.nixlore.dev>
In-Reply-To: <161544@nixpkgs.nixlore.dev>
References: <161544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161544#issuecomment-1051087303
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 2. Hash in your branch: `1vy231m2fm5cgz5nib14ib7ifprajhnbmzf6x4id48h2491m1n24` which is different from "got"
> 
> https://github.com/AndersonTorres/nixpkgs/blob/nixos-21.11/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix#L2339

This is **not** the branch you are supposed to look. Read the manual about backporting:

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#backporting-changes

> Take note of the commits in which the change was introduced into master branch.
> Check out the target release branch, e.g. release-21.11. Do not use a channel branch like nixos-21.11 or nixpkgs-21.11-darwin.

Besides, `nixos-21.11` is protected, I can't merge to it (at least not by myself). 

Again, look at the URL you are citing:

AndersonTorres/nixpkgs/blob/**nixos-21.11**/pkgs/applications/editors/emacs/elisp-packages/elpa-generated.nix#L2339

Backports are not handled on `nixos-*` branches, but on `release-*` branches.

------------------------------------

Nonetheless, there is a bug on my workflow. It picked the older hashes, not the newer ones. I will review them again.
