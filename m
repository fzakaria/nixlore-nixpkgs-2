From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.{torch,torch-bin}: 2.0.1 -> 2.1.1
Date: Wed, 11 Oct 2023 10:13:54 +0000
Message-ID: <259068.c1757329234@nixpkgs.nixlore.dev>
In-Reply-To: <259068@nixpkgs.nixlore.dev>
References: <259068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259068#issuecomment-1757329234
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a very strange bug that occurs in packages that depend on `torch`.
The packages that rely on `setuptools/test.py` now fail this way:
```
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: clip
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
setup.py:3: DeprecationWarning: pkg_resources is deprecated as an API. See https://setuptools.pypa.io/en/latest/pkg_resources.html
  import pkg_resources
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
/nix/store/4d9fqsbh5gb8fqhwcqd9cjkd9icrzqds-python3.10-setuptools-68.0.0/lib/python3.10/site-packages/setuptools/command/test.py:194: _DeprecatedInstaller: setuptools.installer and fetch_build_eggs are deprecated.
!!

        ********************************************************************************
        Requirements should be satisfied by a PEP 517 installer.
        If you are using pip, you can try `pip install --use-pep517`.
        ********************************************************************************

!!
  ir_d = dist.fetch_build_eggs(dist.install_requires)
/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/bin/python3.10: No module named pip
error: Command '['/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/bin/python3.10', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmpytzwa112', '--quiet', 'fsspec']' returned non-zero exit status 1.
```

I tracked down what made this happen. The sole change of torch version is responsible for that.
I mean, only changing the `version` and the `hash` of `torch` leads to this errors.
No other changes were made in the dependencies or anything else...

This is why we have several breakages.

PS: btw, `setuptools/test.py` seems to be deprecated.
