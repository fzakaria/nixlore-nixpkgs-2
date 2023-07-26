From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Wed, 26 Jul 2023 21:32:12 +0000
Message-ID: <245440.rc1275503239@nixpkgs.nixlore.dev>
In-Reply-To: <245440.rc1275452239@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev> <245440.rc1275452239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#discussion_r1275503239
X-GitHub-Login: infinisil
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

Let's wait a bit to see if the issue gets resolved (I see you found a good lead)
