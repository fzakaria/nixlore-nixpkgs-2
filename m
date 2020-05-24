From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: fix virtualenv with Python 2.
Date: Sun, 24 May 2020 08:46:21 +0000
Message-ID: <88756.rc429613757@nixpkgs.nixlore.dev>
In-Reply-To: <88756.rc429613118@nixpkgs.nixlore.dev>
References: <88756@nixpkgs.nixlore.dev> <88756.rc429613118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88756#discussion_r429613757
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/sitecustomize.py b/pkgs/development/interpreters/python/sitecustomize.py
> @@ -21,9 +21,11 @@
> [...]
> -# Check whether we are in a venv. 
> -# Note Python 2 does not support base_prefix so we assume we are not in a venv.
> -in_venv = sys.version_info.major == 3 and sys.prefix != sys.base_prefix
> +# Check whether we are in a venv or virtualenv. 
> +# For Python 3 we check whether our `base_prefix` is different from our current `prefix`.
> +# For Python 2 we check whether the non-standard `real_prefix` is set.
> +# https://stackoverflow.com/questions/1871549/determine-if-python-is-running-inside-virtualenv
> +in_venv = (sys.version_info.major == 3 and sys.prefix != sys.base_prefix) or (sys.version_info.major == 2 and hasattr(sys, "real_prefix"))

At least, it seems `virtualenv` does something with the `pyvenv.cfg`, if present ([search in virtualenv github](https://github.com/pypa/virtualenv/search?q=%22pyvenv.cfg%22&unscoped_q=%22pyvenv.cfg%22)), but that needs more investigation to verify.
