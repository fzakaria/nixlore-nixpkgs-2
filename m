From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.weasyprint: 52 -> 53.4
Date: Thu, 18 Nov 2021 17:08:28 +0000
Message-ID: <146315.rc752452202@nixpkgs.nixlore.dev>
In-Reply-To: <146315.patch.e9511873045e@nixpkgs.nixlore.dev>
References: <146315@nixpkgs.nixlore.dev> <146315.patch.e9511873045e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146315#discussion_r752452202
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydyf/default.nix b/pkgs/development/python-modules/pydyf/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    pytestCheckHook
> +    coverage
> +    ghostscript
> +    pillow
> +    pytest
> +    pytest-cov
> +    pytest-flake8
> +    pytest-isort

pytest should not be added to checkInputs when using pytestCheckHook. in pythonPackages we never want to generate cov reports because it just takes time and there is no advantage in doing it. flake8 tests are not run because they easily break on upgrades and don't provide any benefit. Doing a PR with those changes right now.
