From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.skyfield: init at 1.42
Date: Mon, 28 Feb 2022 01:59:03 +0000
Message-ID: <161918.rc815534797@nixpkgs.nixlore.dev>
In-Reply-To: <161918.rc815503253@nixpkgs.nixlore.dev>
References: <161918@nixpkgs.nixlore.dev> <161918.rc815503253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161918#discussion_r815534797
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skyfield/default.nix b/pkgs/development/python-modules/skyfield/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-NEf9Opqdq8IIDmpO+1bZiD3s8mGteObJs/GHxPx2Gs4=";
> +  };
> +
> +  propagatedBuildInputs = [ certifi numpy sgp4 jplephem ];
> +
> +  checkInputs = [ pandas ipython matplotlib assay ];

Skyfield doesn't use pytest, it uses `assay`. I've changed checkPhase to use `assay --batch skyfield.tests`, but it's trying to pull down external files.

Should I pull them using `fetchurl`, or just disable the tests?
