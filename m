From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trectools: init at 0.0.49
Date: Sat, 16 Jul 2022 23:22:08 +0000
Message-ID: <180500.rc922747934@nixpkgs.nixlore.dev>
In-Reply-To: <180500.patch.bcfdde613d86@nixpkgs.nixlore.dev>
References: <180500@nixpkgs.nixlore.dev> <180500.patch.bcfdde613d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180500#discussion_r922747934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trectools/default.nix b/pkgs/development/python-modules/trectools/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-WgdyFq4oyAj6oMYAwsuNyOjE7AjDFKy6UgfOtBNg5Bo=";
> +  };
> +
> +  patches = [
> +    ./bs4.patch  # use beautifulsoup4 instead of bs4
> +  ];

Please use substituteInPlace in postPatch instead.
