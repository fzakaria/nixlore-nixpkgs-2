From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python39Packages.pytest-xdist is non-deterministic
Date: Fri, 01 Oct 2021 14:14:18 +0000
Message-ID: <139292.c932267748@nixpkgs.nixlore.dev>
In-Reply-To: <139292@nixpkgs.nixlore.dev>
References: <139292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139292#issuecomment-932267748
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that `pytest` itself works it around by wiping out `pytest` bytecode for it not being stable: https://github.com/NixOS/nixpkgs/blob/6bb29572e4dc9410401bd6b6d166549be8427c78/pkgs/development/python-modules/pytest/default.nix#L71-L72

Is it desirable to install those file? (suppose we fix determinism for them) Or it's always a sign of unexpected leftovers?

Casual scan on my local system shows quite a few `-pytest-.*.pyc` files:

```
$ find /nix/store -name '*-pytest-*.pyc' | unnix | tr '/' ' ' | awk '{print $2}' | uniq | sort -u | uniq
python3.9-aiohttp-3.7.4.post0
python3.9-async_generator-1.10
python3.9-Bottleneck-1.3.2
python3.9-debugpy-1.4.3
python3.9-et_xmlfile-1.0.1
python3.9-flaky-3.7.0
python3.9-hypothesis-6.17.3
python3.9-nbval-0.9.6
python3.9-numpy-1.21.2
python3.9-pandas-1.3.2
python3.9-pytest-6.1.2
python3.9-pytest-flake8-1.0.7
python3.9-pytest-forked-1.3.0
python3.9-pytest-mock-3.6.1
python3.9-pytest-randomly-3.10.1
python3.9-pytest-timeout-1.4.2
python3.9-pytest-xdist-2.3.0
python3.9-pytest-xdist-2.3.0.check
python3.9-pyzmq-22.2.1
python3.9-scipy-1.7.1
python3.9-SQLAlchemy-1.4.22
python3.9-SQLAlchemy-1.4.23
python3.9-SQLAlchemy-1.4.25
python3.9-tables-3.6.1
python3.9-typeguard-2.12.1
```
