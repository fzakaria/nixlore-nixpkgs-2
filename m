From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.django-widget-tweaks: init at 1.4.8
Date: Tue, 18 Aug 2020 09:08:50 +0000
Message-ID: <95737.rc472032337@nixpkgs.nixlore.dev>
In-Reply-To: <95737.rc472008228@nixpkgs.nixlore.dev>
References: <95737@nixpkgs.nixlore.dev> <95737.rc472008228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95737#discussion_r472032337
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-widget-tweaks/default.nix b/pkgs/development/python-modules/django-widget-tweaks/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub { # package from Pypi missing runtests.py
> +    owner = "jazzband";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "00w1ja56dc7cyw7a3mph69ax6mkch1lsh4p98ijdhzfpjdy36rbg";
> +  };
> +
> +  checkPhase = "python runtests.py";

Fixed, thank you! Verified that tests work in pypy (`pypy3Packages.django-widget-tweaks`).
