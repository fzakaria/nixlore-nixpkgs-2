From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix passing qt5 version to pythonInterpreters
Date: Tue, 22 Sep 2020 19:02:47 +0000
Message-ID: <98197.rc492968035@nixpkgs.nixlore.dev>
In-Reply-To: <98197.rc490835868@nixpkgs.nixlore.dev>
References: <98197@nixpkgs.nixlore.dev> <98197.rc490835868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98197#discussion_r492968035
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

Thank you for the detailed investigation! Its interesting to see how big of an impact the chosen solution can have.

I've kept my commit mostly as it was, just using `final` now instead of `pkgs`. I am not going to take your other proposed changes though, mostly for simplicity. I find it important that there is a general and correct way for overriding, thus if the Python packages set needs a different `pkgs` it needs to be overridden in `pkgs`, and not one level down only, in `pythonInterpreters`. 

The performance impact, while definitely relevant, is due to the general method used; nested fixed-points along with `self` references in the interpreter. This needs to be fixed elsewhere.
