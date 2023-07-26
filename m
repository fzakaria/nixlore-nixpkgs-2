From: "luizribeiro" <luizribeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Wed, 26 Jul 2023 22:15:56 +0000
Message-ID: <245440.rc1275534548@nixpkgs.nixlore.dev>
In-Reply-To: <245440.rc1275452239@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev> <245440.rc1275452239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#discussion_r1275534548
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

We have these options now:

1. Pin to 0.11.4 (current state of this PR)
2. ~Upgrade to 0.11.8 and apply a patch which starts generating `setup.py`~ This actually didn't work, I believe because it only affects releases to pypi?
3. Upgrade to 0.11.8 and apply a patch which moves from using `poetry` to using `setuptools` (see my most recent comment on https://github.com/sdispater/tomlkit/pull/306)
4. Wait until a new release of `tomlkit` comes out with a fix

I'm personally leaning towards ~2~ 3, since it's the least intrusive change to `nixpkgs` (and hence simpler to remove once we figure out the solution upstream).

What do you think?
