From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 10081 packages disapeared from packages.json
Date: Fri, 19 Feb 2021 09:58:12 +0000
Message-ID: <110348.c781968773@nixpkgs.nixlore.dev>
In-Reply-To: <110348@nixpkgs.nixlore.dev>
References: <110348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110348#issuecomment-781968773
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak `emacs26Packages`, `emacs27Packages` and so on were moved to their respective interpreters as `emacs26.pkgs` & `emacs27.pkgs` in https://github.com/NixOS/nixpkgs/pull/107152.
Partly this is to fix the asymmetry of not having package sets available for the `emacs*-nox` packages.

The old names now only exists as aliases which probably explains why they have disappeared from Repology.

I think this opens up a question regarding if we should remove `dontRecurseIntoAttrs` from `emacs*.pkgs`.
We've tried this before and it makes tools like `nix search` a lot slower since these package sets are pretty massive.

Maybe we should only expose `emacs.pkgs` for the default Emacs package but not for the rest?
That way we also don't count every package in the sets N times (where N is the number of distinct Emacs packages).
