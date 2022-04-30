From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Sat, 30 Apr 2022 12:22:06 +0000
Message-ID: <170756.rc862349971@nixpkgs.nixlore.dev>
In-Reply-To: <170756.rc861302615@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev> <170756.rc861302615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#discussion_r862349971
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipython-sql/default.nix b/pkgs/development/python-modules/ipython-sql/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace setup.py --replace 'prettytable<1' prettytable
> +  '';
> +
> +  preBuild = ''
> +    # setup.py reads this but it's not shipped with the PyPI package
> +    touch NEWS.rst
> +  '';

Fixed.
