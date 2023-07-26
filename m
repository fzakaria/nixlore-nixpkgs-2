From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Wed, 26 Jul 2023 21:08:11 +0000
Message-ID: <245440.rc1275485515@nixpkgs.nixlore.dev>
In-Reply-To: <245440.rc1275452239@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev> <245440.rc1275452239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#discussion_r1275485515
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

> but this looks like some upstream inconsistency which shouldn't have happened.

Why do you say so? They're using `pyproject.toml` to manage their packaging, so there's no need for a `setup.py`. In fact, the PyPA's sample project only has `pyproject.toml` as of last year: https://github.com/pypa/sampleproject/commit/aeeb50a948addcb712ad4261df472263514991e1

They might not have announced it as a breaking change on 0.11.7 so, sure, it might be an inconsistency. But I don't think it's worth a bug report upstream unless I'm missing something.
