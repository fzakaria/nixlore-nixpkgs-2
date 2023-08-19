From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.insteon-frontend-home-assistant: unpin setuptools dependency
Date: Sat, 19 Aug 2023 02:22:30 +0000
Message-ID: <248859.rc1299014842@nixpkgs.nixlore.dev>
In-Reply-To: <248859.rc1299013002@nixpkgs.nixlore.dev>
References: <248859@nixpkgs.nixlore.dev> <248859.rc1299013002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248859#discussion_r1299014842
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix b/pkgs/development/python-modules/insteon-frontend-home-assistant/default.nix
> @@ -17,8 +19,18 @@ buildPythonPackage rec {
> [...]
> +      url = "https://github.com/pyinsteon/insteon-panel/commit/2297eb05668907edd03633f244e5876990e340c7.patch";
> +      hash = "sha256-kTu1+IwDrcdqelyK/vfhxw8MQBis5I1jag7YTytKQhs=";
> +    })
> +  ];
> +
>    nativeBuildInputs = [
>      setuptools
> +    wheel

Good question. The patch removes declaring it as a build dependency in pyproject.toml but it doesn't mean that wheel isn't a dependency. [PEP 517](https://peps.python.org/pep-0517/) describes that a build backend like setuptools can declare additional build dependencies via the `get_requires_for_build_wheel` and `get_requires_for_build_sdist` methods, which setuptools does. It's best practice not to include wheel as a dependency in pyproject.toml because then it will be downloaded even in an sdist build (though that doesn't apply to us in nixpkgs).
