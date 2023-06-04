From: "Laurent2916" <Laurent2916@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.fugashi: init at 1.2.1
Date: Sun, 04 Jun 2023 09:45:48 +0000
Message-ID: <235798.rc1216474864@nixpkgs.nixlore.dev>
In-Reply-To: <235798.rc1216047776@nixpkgs.nixlore.dev>
References: <235798@nixpkgs.nixlore.dev> <235798.rc1216047776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235798#discussion_r1216474864
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fugashi/default.nix b/pkgs/development/python-modules/fugashi/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  SETUPTOOLS_SCM_PRETEND_VERSION = version;
> +
> +  propagatedBuildInputs = [ cython ];
> +
> +  nativeBuildInputs = [ mecab setuptools-scm ];
> +

🤔 pytest tests are failing:
```
python3.10-fugashi> fugashi/__init__.py:1: in <module>
python3.10-fugashi>     from .fugashi import *
python3.10-fugashi> E   ModuleNotFoundError: No module named 'fugashi.fugashi'
```
Seems like the [compiled cython package](https://github.com/polm/fugashi/blob/master/setup.py#L25-L31) cannot be imported in [\_\_init\_\_.py](https://github.com/polm/fugashi/blob/master/fugashi/__init__.py#L1)

Do you know a solution to this problem ? Or should we just add a `doCheck = false;` ?
