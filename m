From: "jorsn" <jorsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix passing qt5 version to pythonInterpreters
Date: Fri, 18 Sep 2020 22:12:55 +0000
Message-ID: <98197.rc491216567@nixpkgs.nixlore.dev>
In-Reply-To: <98197.rc490835868@nixpkgs.nixlore.dev>
References: <98197@nixpkgs.nixlore.dev> <98197.rc490835868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98197#discussion_r491216567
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

BTW: If qutebrowser were defined in `pkgs/top-level/python-packages.nix` the double-callPackage trick would be superfluous.
