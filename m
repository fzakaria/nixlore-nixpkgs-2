From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 14 Apr 2021 23:13:51 +0000
Message-ID: <119398.c819908770@nixpkgs.nixlore.dev>
In-Reply-To: <119398@nixpkgs.nixlore.dev>
References: <119398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119398#issuecomment-819908770
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python3Packages.sphinx_rtd_theme` now relies on `npm` in setup.py. Therefore  72ccdc1ff46f2ab4b21a0d0c37ff0f6f9a681d5b breaks the package. @FRidh @jonringer 

https://nix-cache.s3.amazonaws.com/log/a2bf6ba7z43hy50ydkv3swhli4hssqjf-python3.8-sphinx_rtd_theme-0.5.1.drv

https://github.com/readthedocs/sphinx_rtd_theme/blob/master/setup.py#L11-L26

```
class WebpackBuildCommand(setuptools.command.build_py.build_py):

    """Prefix Python build with Webpack asset build"""

    def run(self):
        if not 'CI' in os.environ and not 'TOX_ENV_NAME' in os.environ:
            subprocess.run(['npm', 'install'], check=True)
            subprocess.run(['node_modules/.bin/webpack', '--config', 'webpack.prod.js'], check=True)
        setuptools.command.build_py.build_py.run(self)
```
