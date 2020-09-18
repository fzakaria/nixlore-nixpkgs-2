From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix passing qt5 version to pythonInterpreters
Date: Fri, 18 Sep 2020 10:46:39 +0000
Message-ID: <98197.rc490862001@nixpkgs.nixlore.dev>
In-Reply-To: <98197.rc490835868@nixpkgs.nixlore.dev>
References: <98197@nixpkgs.nixlore.dev> <98197.rc490835868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98197#discussion_r490862001
X-GitHub-Login: FRidh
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

> Why the with and not pkgs_.libsForQt5? I think with is only to be used when there's a great gain from it, because it can obfuscate where functions come from. However, there's no benefit but it doesn't hurt, I think.

Right, had to clean that up.

> Second, and importantly: This has no effect on qutebrowser. Not qutebrowser but python3 needs overridden pkgs. qutebrowser needs overridden python3, like the one I passed in #98185, not pkgs

I just force-pushed a change and we now have the same store paths.

The `pkgs` passed to `pythonInterpreters` is now also extended, to ensure no other Python overrides are lost. This part I consider important.
