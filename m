From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-maps: fix
Date: Sat, 20 Mar 2021 23:36:54 +0000
Message-ID: <117045.rc598188845@nixpkgs.nixlore.dev>
In-Reply-To: <117045.rc598146423@nixpkgs.nixlore.dev>
References: <117045@nixpkgs.nixlore.dev> <117045.rc598146423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117045#discussion_r598188845
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/geomag/default.nix b/pkgs/development/python-modules/geomag/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "rinigus";
> +    repo = "geomag";
> +    rev = "8eb9a730c8643fb7d63fdee4fd9a195ee8ba4df2";
> +    sha256 = "1c1s75g3xfjib396y486sdbqsp4rkpvvcla3j2221symdx1l29s2";
> +  };
> +
> +  propagatedBuildInputs = lib.optional (pythonOlder "3.2") functools32;

optionals makes sure that the 2nd argument is a list. optional could be anything.
