From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pypy{27,38,39}: 7.3.9 -> 7.3.11
Date: Fri, 06 Jan 2023 19:27:53 +0000
Message-ID: <209100.c1374036081@nixpkgs.nixlore.dev>
In-Reply-To: <209100@nixpkgs.nixlore.dev>
References: <209100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209100#issuecomment-1374036081
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thiagokokada I don't think so, since I got the errors almost instantly on `nix-build -A pypy39` against master:

```
$ nix-build -A pypy39
these 12 derivations will be built:
  /nix/store/m8yqb7v3awpaidvm8smf2kklpd5ic1g9-setuptools-44.0.0-sdist.tar.gz.drv
  /nix/store/6cy2y2q6jfkq4ac23y0hh53k2dzs5w3c-pypy2.7-bootstrapped-pip-20.3.4.drv
  /nix/store/2r8ljgy63zdclrrkk6dfsckrjhajirz7-pypy2.7-setuptools-44.0.0.drv
  /nix/store/4jzx3mk4s0hm4fawzw17ks22hbn62kha-python-catch-conflicts-hook.drv
  /nix/store/sqy23d792ndbn9ah4h5mrg7bpckhdd39-setuptools-check-hook.drv
  /nix/store/gb3sb2fhzrmh8s5ni00vdvd2dvzynn3b-pypy2.7-wheel-0.37.1.drv
  /nix/store/w221r27kwci1c5ikw62j4xbwp0rcgsmr-setuptools-setup-hook.drv
  /nix/store/h8n4ix185w8h54aglhbq8npqw64myp2h-pypy2.7-pip-20.3.4.drv
  /nix/store/xa18xmkv753cpkb6j5776wrhs2pbqrsd-pip-install-hook.drv
  /nix/store/850qanmfm72qabafj8g6sly1ajv8h9b4-pypy2.7-pycparser-2.21.drv
  /nix/store/q3lhq96hmh0nc7w5ywmn9qa3pvg700dc-pypy-7.3.11-env.drv
  /nix/store/n5yl6ls3pvsivibcfnjl8vvr1wjh19jr-pypy3.9-7.3.11.drv
building '/nix/store/m8yqb7v3awpaidvm8smf2kklpd5ic1g9-setuptools-44.0.0-sdist.tar.gz.drv'...
unpacking sources
unpacking source archive /nix/store/vp039y542nr4qq62lxm7d3sd4piix1fi-setuptools-44.0.0-source
source root is setuptools-44.0.0-source
patching sources
applying patch /nix/store/0qzs4kq2lvl09k80nf54bl00hd2ylfam-tag-date.patch
patching file setup.cfg
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
debug: WARNING: Library path not found, using compiled-in sys.path, with
debug: WARNING: sys.prefix = '/private/tmp/nix-build-pypy-7.3.11.drv-0/pypy2.7-v7.3.11-src'
debug: WARNING: Make sure the pypy binary is kept inside its tree of files.
debug: WARNING: It is ok to create a symlink to it from somewhere else.
'import site' failed
debug: OperationError:
debug:  operror-type: ImportError
debug:  operror-value: No module named encodings
```

 While `nix-build -A pypy39 --argstr system "x86_64-darwin"` seems to build fine.
