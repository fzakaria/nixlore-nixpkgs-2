From: "spott" <spott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipx: virtual environment symlink points to nix store path instead of nix profile path
Date: Wed, 06 Sep 2023 19:55:23 +0000
Message-ID: <171429.c1709011422@nixpkgs.nixlore.dev>
In-Reply-To: <171429@nixpkgs.nixlore.dev>
References: <171429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171429#issuecomment-1709011422
X-GitHub-Login: spott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a different result than you are:

```
which python3.10                                                                                                                                                                          ~
/Users/spott/.nix-profile/bin/python
λ › python3.10                                                                                                                                                                                ~
Python 3.10.12 (main, Aug 24 2023, 05:19:11) [Clang 11.1.0 ] on darwin
Type "help", "copyright", "credits" or "license" for more information.
>>> import sys; sys.executable
'/nix/store/my12ln4rzvqiinyi2f3cyyvsvs29s7aq-python3-3.10.12-env/bin/python3.10'
```

I get the same result with `python3`, and `python`.

The env variable `PIPX_DEFAULT_PYTHON` can change the python interpreter that is used.  I'm not sure if there is a way to set that for the python package when it is installed.
