From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gaphor: init at 2.6.5
Date: Sat, 06 Nov 2021 11:10:48 +0000
Message-ID: <142708.rc744113103@nixpkgs.nixlore.dev>
In-Reply-To: <142708.rc739656986@nixpkgs.nixlore.dev>
References: <142708@nixpkgs.nixlore.dev> <142708.rc739656986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142708#discussion_r744113103
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gaphor/default.nix b/pkgs/tools/misc/gaphor/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  format = "pyproject";
> +
> +  src = python3.pkgs.fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-IFsbWx5lblKsnEibVihM6ZPRoydXC+JM1gdZEUUTKxw=";
> +  };
> +
> +  strictDeps = false;

Have you looked into this issue in more detail? It [does seem](https://github.com/gaphor/gaphor/commit/77aaf37846625f8e5306ae53ae9c866a3d08451d) like PangoCairo is quite important for the package's functionality. Maybe [this issue](https://github.com/qtile/qtile/issues/1473) helps.
