From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Wed, 26 Jul 2023 21:37:33 +0000
Message-ID: <245440.rc1275507161@nixpkgs.nixlore.dev>
In-Reply-To: <245440.rc1275452239@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev> <245440.rc1275452239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#discussion_r1275507161
X-GitHub-Login: luizribeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
> @@ -54,7 +54,9 @@ buildPythonPackage rec {
>      pytest-mock
>      pytestCheckHook
>      setuptools
> -    tomlkit
> +    # tomlkit 0.11.6 is the last version to not rely on poetry to build,
> +    # so we use it here to prevent a circular dependency
> +    tomlkit_11_6

@infinisil, would you be open to us landing this as is? Telegraf is currently pretty much unusable because of the `pkgs.format.toml` issue.

I'm also not super sure that setting `tool.poetry.build.generate-setup-file` upstream is a reasonable solution, since that option is going to be removed from `poetry` in the future (see https://python-poetry.org/blog/announcing-poetry-1.3.0/#generate-setup-file--false).

A solution might be for us to allow for Python packages with the `pyproject` `format` to be built with `pip` instead of `poetry` within `nixpkgs`. But I haven't looked into how that would happen yet.
