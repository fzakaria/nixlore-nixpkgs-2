From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.luddite: init at 1.0.2
Date: Sun, 25 Jul 2021 17:43:07 +0000
Message-ID: <131182.rc676179896@nixpkgs.nixlore.dev>
In-Reply-To: <131182.patch.7038d52057ff@nixpkgs.nixlore.dev>
References: <131182@nixpkgs.nixlore.dev> <131182.patch.7038d52057ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131182#discussion_r676179896
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/luddite/default.nix b/pkgs/development/python-modules/luddite/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    # Requires pre-release patch from master branch
> +    rev = "e26c0f90629fd362f3683477c0b7790899f43779";
> +    sha256 = "IgpK4N+zPjRa8xOC4JfWEOOZ62aQGbUaPVc2cFfL0fU=";
> +  };
> +
> +  propagatedBuildInputs = [ setuptools ];
> +
> +  checkInputs = [ pytestCheckHook pytest-cov pytest-socket pytest-mock ];

The coverage doesn't add value for us. Could you please patch it out?

```suggestion
  checkInputs = [ pytestCheckHook pytest-socket pytest-mock ];
```

and add something like:

```nix
postPatch = ''
  substituteInPlace setup.cfg \
    --replace "--cov=luddite --cov-report=html --cov-report=term --no-cov-on-fail" ""
  '';
```
