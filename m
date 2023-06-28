From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.mashumaro: init at 3.8.1
Date: Wed, 28 Jun 2023 10:34:04 +0000
Message-ID: <240234.rc1245021614@nixpkgs.nixlore.dev>
In-Reply-To: <240234.rc1244678800@nixpkgs.nixlore.dev>
References: <240234@nixpkgs.nixlore.dev> <240234.rc1244678800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240234#discussion_r1245021614
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mashumaro/default.nix b/pkgs/development/python-modules/mashumaro/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, pendulum
> +, pytest-mock
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "mashumaro";
> +  version = "3.8.1";
> +  format = "pyproject";

I wasn't sure about this so I did some research. TLDR: I still think `pyproject` format is appropriate, and I'll explain (but I can be convinced otherwise).

[PEP 518](https://peps.python.org/pep-0518/#build-system-table) defines the `build-system-table` section and specifies that, when it's missing, it should default to:

```
[build-system]
# Minimum requirements for the build system to execute.
requires = ["setuptools", "wheel"]  # PEP 508 specifications.
```

[PEP 517](https://peps.python.org/pep-0517/) introduces the `build-backend` key that is specified in the setuptools documentation. It says:

> If the pyproject.toml file is absent, or the build-backend key is missing, the source tree is not using this specification, and tools should revert to the legacy behaviour of running setup.py (either directly, or by implicitly invoking the setuptools.build_meta:__legacy__ backend).

What I interpret from this is that all of the tools we use in the Python ecosystem are already required to fall back to using setuptools and setup.py when build-backend is missing.

Given this, I feel like the presence of pyproject.toml should be enough to trigger switching the format. Then, if upstream incorporates PEP 517, it will happen transparently.
