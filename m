From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ibis-framework: 2.1.1 -> 3.0.2
Date: Fri, 29 Apr 2022 04:46:50 +0000
Message-ID: <170756.rc861456995@nixpkgs.nixlore.dev>
In-Reply-To: <170756.rc861302857@nixpkgs.nixlore.dev>
References: <170756@nixpkgs.nixlore.dev> <170756.rc861302857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170756#discussion_r861456995
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipython-sql/default.nix b/pkgs/development/python-modules/ipython-sql/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    # setup.py reads this but it's not shipped with the PyPI package
> +    touch NEWS.rst
> +  '';
> +
> +  # tests aren't shipped with the PyPI package and there's no 0.4.0 tag in the
> +  # repo
> +  doCheck = false;
> +

Ah OK.
I just had a look at the code and https://github.com/catherinedevlin/ipython-sql/commit/117764caf099d80100ed4b09fc004b55eed6f121 seems to be the 0.4.0 version commit.

Maybe it is worth using this instead of pypi?
