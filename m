From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jax: init at 0.2.19, jaxlib: init at 0.1.71
Date: Fri, 20 Aug 2021 22:24:21 +0000
Message-ID: <134894.c902988051@nixpkgs.nixlore.dev>
In-Reply-To: <134894@nixpkgs.nixlore.dev>
References: <134894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134894#issuecomment-902988051
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On my (outdated) linux machine I'm getting:
```
>>> import jax
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
  File "/nix/store/994kvxz1n7qch3zn8gfxi9wdd7nkzlm7-python3.9-jax-0.2.19/lib/python3.9/site-packages/jax/__init__.py", line 37, in <module>
    from . import config as _config_module
  File "/nix/store/994kvxz1n7qch3zn8gfxi9wdd7nkzlm7-python3.9-jax-0.2.19/lib/python3.9/site-packages/jax/config.py", line 18, in <module>
    from jax._src.config import config
  File "/nix/store/994kvxz1n7qch3zn8gfxi9wdd7nkzlm7-python3.9-jax-0.2.19/lib/python3.9/site-packages/jax/_src/config.py", line 27, in <module>
    from jax import lib
  File "/nix/store/994kvxz1n7qch3zn8gfxi9wdd7nkzlm7-python3.9-jax-0.2.19/lib/python3.9/site-packages/jax/lib/__init__.py", line 71, in <module>
    cpu_feature_guard.check_cpu_features()
RuntimeError: This version of jaxlib was built using AVX instructions, which your CPU and/or operating system do not support. You may be able work around this issue by building jaxlib from source.
```
So it may be worth considering building jaxlib from source but honestly that also sounds like a PITA.
