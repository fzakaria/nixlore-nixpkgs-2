From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: 1.4.2 -> 1.5.1
Date: Thu, 06 Jul 2023 06:29:54 +0000
Message-ID: <241458.rc1253993171@nixpkgs.nixlore.dev>
In-Reply-To: <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
References: <241458@nixpkgs.nixlore.dev> <241458.patch.a604feb924a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241458#discussion_r1253993171
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/poetry/unwrapped.nix b/pkgs/tools/package-management/poetry/unwrapped.nix
> @@ -84,12 +85,12 @@ buildPythonPackage rec {
>      shellingham
>      tomlkit
>      trove-classifiers
> +    tomli
> +    tomli-w

I don't think `tomli-w` is used in `poetry`, only in `poetry-core`. Also, `tomli` should only be required if the python version is older than 3.11 because in `poetry` uses `tomllib` in 3.11.

https://github.com/python-poetry/poetry/blob/3fbd794ab8ab09bf99f90116c463996031b5544d/pyproject.toml#L59
