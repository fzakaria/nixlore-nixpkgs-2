From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Sat, 05 Dec 2020 05:41:51 +0000
Message-ID: <104810.c739130577@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-739130577
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm getting this error from `kapidox` now:
> > ```
> > build flags: -j8 -l8 SHELL=/nix/store/avpb88nl8gx2ghfj6w704b5sfzldn8rn-bash-4.4-p23>
> > Scanning dependencies of target build
> > Traceback (most recent call last):
> >   File "setup.py", line 4, in <module>
> >     from setuptools import setup
> > ImportError: No module named setuptools
> > ```
>
> @Thra11 or @ttuegel can you cherry-pick this commit [hamburger1984@17afe22](https://github.com/hamburger1984/nixpkgs/commit/17afe22bd318fab12e75befbdde148562fd191db)

This is what I came up with too but I think that it is broken? (and already was) even with that. at least most of the binaries do not work.
```
05:23:07 [kiwi@mvp-nixos nixpkgs]$ for i in /nix/store/xirljrmj32n8l22k3ajpi5ml5s9nqr1p-kapidox-5.76.0-bin/bin/*; do echo -e "\nrealpath $i"; $i; done

realpath /nix/store/xirljrmj32n8l22k3ajpi5ml5s9nqr1p-kapidox-5.76.0-bin/bin/depdiagram-generate
Traceback (most recent call last):
  File "/nix/store/xirljrmj32n8l22k3ajpi5ml5s9nqr1p-kapidox-5.76.0-bin/bin/depdiagram-generate", line 4, in <module>
    __import__('pkg_resources').run_script('kapidox==5.76.0', 'depdiagram-generate')
ModuleNotFoundError: No module named 'pkg_resources'

realpath /nix/store/xirljrmj32n8l22k3ajpi5ml5s9nqr1p-kapidox-5.76.0-bin/bin/depdiagram-generate-all
Usage: depdiagram-generate-all <dot_dir> <png_dir>

realpath /nix/store/xirljrmj32n8l22k3ajpi5ml5s9nqr1p-kapidox-5.76.0-bin/bin/depdiagram-prepare
Traceback (most recent call last):
  File "/nix/store/xirljrmj32n8l22k3ajpi5ml5s9nqr1p-kapidox-5.76.0-bin/bin/depdiagram-prepare", line 4, in <module>
    __import__('pkg_resources').run_script('kapidox==5.76.0', 'depdiagram-prepare')
ModuleNotFoundError: No module named 'pkg_resources'

realpath /nix/store/xirljrmj32n8l22k3ajpi5ml5s9nqr1p-kapidox-5.76.0-bin/bin/kapidox_generate
Traceback (most recent call last):
  File "/nix/store/xirljrmj32n8l22k3ajpi5ml5s9nqr1p-kapidox-5.76.0-bin/bin/kapidox_generate", line 4, in <module>
    __import__('pkg_resources').run_script('kapidox==5.76.0', 'kapidox_generate')
ModuleNotFoundError: No module named 'pkg_resources'
```
I don't think that's what it's supposed to do but I'm not sure. :smile:
