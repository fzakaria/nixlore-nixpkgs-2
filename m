From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: use stripped-down python27
Date: Sun, 18 Dec 2022 10:44:59 +0000
Message-ID: <205815.c1356770656@nixpkgs.nixlore.dev>
In-Reply-To: <205815@nixpkgs.nixlore.dev>
References: <205815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205815#issuecomment-1356770656
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> According to git bisect, this broke msmtp on aarch64-darwin once again:
>
> ```
> $ nix-env --install --attr nixpkgs.msmtp
> installing 'msmtp-1.8.22'
> these 17 derivations will be built:
>   /nix/store/w84xx9vjlpbng8g4pi37p0lpfdiqidjc-setuptools-44.0.0-sdist.tar.gz.drv
>   /nix/store/0bfsfdqvfscydkgbmlsdlnjl47wqv7g1-python2.7-bootstrapped-pip-20.3.4.drv
>   /nix/store/mgv8qva8jpgdjf0rh23v93jacs7wi3np-python2.7-setuptools-44.0.0.drv
>   /nix/store/wicv0n5wvnw72v2ylbkchfg6rdwjzrp6-python-catch-conflicts-hook.drv
>   /nix/store/1k926f8cmympsaq53z96n9nxfxwavv4s-python2.7-wheel-0.37.1.drv
>   /nix/store/3ynm4kga7y88xxjbcljb879izygr6r0q-setuptools-check-hook.drv
>   /nix/store/4s71daz5zvmlb4p874wl01fmpkvvvg68-python2.7-pip-20.3.4.drv
>   /nix/store/f5srijfvc2r1q6nmc751vvqlqfs68m6h-setuptools-setup-hook.drv
>   /nix/store/mlrlxjl0saqs6dgy4g09w63axd28l3kp-pip-install-hook.drv
>   /nix/store/6q4mr09ybjr2sz4ayxvrfkkyqs43pam6-python2.7-configargparse-1.5.3.drv
>   /nix/store/nqys5pflbwlbsl5q4rmx201y8z4k87jn-python2.7-typing-3.10.0.0.drv
>   /nix/store/pnrsyjv1wfarqkrn2vlkyz04bskhz31x-python2.7-oil-pyyajl-unstable-2019-12-05.drv
>   /nix/store/q7bwcalcy41f9p2npj330kxih30rlwi5-python2.7-six-1.16.0.drv
>   /nix/store/kjr7q8ybr1zq77whj23r33gmx0f7zza0-python2.7-oildev-unstable-2021-07-14.drv
>   /nix/store/ydvmd1rvqb8dr2hc27sppcbr42nbffxb-resholve-0.8.3.drv
>   /nix/store/yqjm64igbpxrricw2gqs36p13r6vfhgn-msmtp-scripts-1.8.22.drv
>   /nix/store/rhn415296v188i1m21fyk8zig63k5hp7-msmtp-1.8.22.drv
> building '/nix/store/w84xx9vjlpbng8g4pi37p0lpfdiqidjc-setuptools-44.0.0-sdist.tar.gz.drv'...
> unpacking sources
> unpacking source archive /nix/store/vp039y542nr4qq62lxm7d3sd4piix1fi-setuptools-44.0.0-source
> source root is setuptools-44.0.0-source
> patching sources
> applying patch /nix/store/0qzs4kq2lvl09k80nf54bl00hd2ylfam-tag-date.patch
> patching file setup.cfg
> updateAutotoolsGnuConfigScriptsPhase
> configuring
> no configure script, doing nothing
> building
> adding minimal entry_points
> Regenerating egg_info
> Traceback (most recent call last):
>   File "setup.py", line 9, in <module>
>     import setuptools
>   File "/private/tmp/nix-build-setuptools-44.0.0-sdist.tar.gz.drv-0/setuptools-44.0.0-source/setuptools/__init__.py", line 20, in <module>
>     from setuptools.dist import Distribution, Feature
>   File "/private/tmp/nix-build-setuptools-44.0.0-sdist.tar.gz.drv-0/setuptools-44.0.0-source/setuptools/dist.py", line 36, in <module>
>     from setuptools import windows_support
>   File "/private/tmp/nix-build-setuptools-44.0.0-sdist.tar.gz.drv-0/setuptools-44.0.0-source/setuptools/windows_support.py", line 2, in <module>
>     import ctypes
>   File "/nix/store/8k88l2zlz2nfmx58wd7hh9l1bknihr5v-python-2.7.18.5/lib/python2.7/ctypes/__init__.py", line 7, in <module>
>     from _ctypes import Union, Structure, Array
> ImportError: No module named _ctypes
> Traceback (most recent call last):
>   File "bootstrap.py", line 64, in <module>
>     __name__ == '__main__' and main()
>   File "bootstrap.py", line 61, in main
>     run_egg_info()
>   File "bootstrap.py", line 54, in run_egg_info
>     subprocess.check_call(cmd)
>   File "/nix/store/8k88l2zlz2nfmx58wd7hh9l1bknihr5v-python-2.7.18.5/lib/python2.7/subprocess.py", line 190, in check_call
>     raise CalledProcessError(retcode, cmd)
> subprocess.CalledProcessError: Command '['/nix/store/8k88l2zlz2nfmx58wd7hh9l1bknihr5v-python-2.7.18.5/bin/python2.7', u'setup.py', u'egg_info']' returned non-zero exit status 1
> ```
>
> Also visible in hydra: https://hydra.nixos.org/build/201948363/nixlog/1

Works in `x86_64-darwin`, would like help to debug here since I have no access to a `aarch-darwin` machine.
