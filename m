From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Thu, 07 Oct 2021 19:08:29 +0000
Message-ID: <140627.rc724458310@nixpkgs.nixlore.dev>
In-Reply-To: <140627.patch.ca285f0e0f34@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev> <140627.patch.ca285f0e0f34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#discussion_r724458310
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mypy-zope/default.nix b/pkgs/development/python-modules/mypy-zope/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "8eea53a0ecce8bce433527d1cccb4e2e32da07b730f4730c6a503ebddf297520";
> +  };
> +
> +  postPatch = ''
> +    sed -i "s/mypy==0.910/mypy/" setup.cfg

Please use substituteInPlace.
