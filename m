From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.skyfield: init at 1.42
Date: Sun, 27 Feb 2022 22:48:47 +0000
Message-ID: <161918.rc815503253@nixpkgs.nixlore.dev>
In-Reply-To: <161918.patch.b915c914827a@nixpkgs.nixlore.dev>
References: <161918@nixpkgs.nixlore.dev> <161918.patch.b915c914827a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161918#discussion_r815503253
X-GitHub-Login: jonringer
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

please add pytestCheckHook, as that will error if tests aren't ran.

sometimes the sdist have tests filtered out, so github should be pulled in that case
