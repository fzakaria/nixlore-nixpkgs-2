From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Wed, 26 Jul 2023 22:24:08 +0000
Message-ID: <245440.rc1275540568@nixpkgs.nixlore.dev>
In-Reply-To: <245440.rc1275452239@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev> <245440.rc1275452239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#discussion_r1275540568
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

Oh yeah good point, I like number 2, but still I'd like to give upstream some time to respond. If you need the fix immediately you can still apply it as a patch to Nixpkgs, or use overlays.
