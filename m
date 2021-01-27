From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.jupyter-server-proxy: init at 1.5.4
Date: Wed, 27 Jan 2021 06:03:51 +0000
Message-ID: <110907.rc565049045@nixpkgs.nixlore.dev>
In-Reply-To: <110907.patch.f27edf057845@nixpkgs.nixlore.dev>
References: <110907@nixpkgs.nixlore.dev> <110907.patch.f27edf057845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110907#discussion_r565049045
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyter-server-proxy/default.nix b/pkgs/development/python-modules/jupyter-server-proxy/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  checkInputs = [
> +    pytest
> +    pytest-asyncio
> +  ];
> +
> +  # tests require network
> +  doCheck = false;

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors. Please see [pythonImportsCheck documentation](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck) for more information.
