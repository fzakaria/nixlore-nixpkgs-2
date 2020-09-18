From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix passing qt5 version to pythonInterpreters
Date: Fri, 18 Sep 2020 09:53:35 +0000
Message-ID: <98197.rc490835868@nixpkgs.nixlore.dev>
In-Reply-To: <98197.patch.626ce32e9fd5@nixpkgs.nixlore.dev>
References: <98197@nixpkgs.nixlore.dev> <98197.patch.626ce32e9fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98197#discussion_r490835868
X-GitHub-Login: jorsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -22836,19 +22837,12 @@ in
> [...]
> -    python3 = python;
> -  };
> +    # Undo the override that is done for the whole python packages set
> +    pkgs_ = pkgs.extend (final: prev: {
> +      qt5 = prev.qt515;
> +      libsForQt5 = prev.libsForQt515;
> +    });
> +  in with pkgs_; libsForQt5.callPackage ../applications/networking/browsers/qutebrowser { };

First one unimportant thing: Why the `with` and not `pkgs_.libsForQt5`? I think `with` is only to be used when there's a great gain from it, because it can obfuscate where functions come from. However, there's no benefit but it doesn't hurt, I think.

Second, and importantly: This has no effect on qutebrowser. Not qutebrowser but python3 needs overridden `pkgs`. qutebrowser needs overridden `python3`, like the one I passed in #98185, not `pkgs`. Maybe it makes sense to override `python3` in `pkgs` for qutebrowser, so `pkgs.extend { python3 = ... }`. But this means more recursive evaluations, and it's probably sufficient to just pass qutebrowser the overridden `python3 = (pkgs.pythonInterpreters.override { inherit pkgs; }).python38`.

**Edit:** This becomes inconsisten when a package calls a subpackage with `callPackage` and the subpackage uses `pythonPackages.callPackage`. But this case is probably not too frequent and it applies to every overriding. So I think, it is sufficient to handle what we have (qutebrowser) and not make qutebrowser the canonical example for everything if this requires more nixpkgs evaluations.

On the toplevel, `pkgs.libsForQt5 == pkgs.libsForQt515` anyway, but to any package in `python*Packages`, `pkgs.libsForQt5 == pkgs.libsForQt514`. As qutebrowser uses PyQt5, the python packages need to be evaluated with qt5, hence with the override above.
