From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python 3.9 doesn't detect libraries installed using withPackages
Date: Sat, 02 Oct 2021 11:43:58 +0000
Message-ID: <140174.c932737814@nixpkgs.nixlore.dev>
In-Reply-To: <140174@nixpkgs.nixlore.dev>
References: <140174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140174#issuecomment-932737814
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I couldn't reproduce the bug either. I have tried `nix-shell --pure` below shell.nix
```nix
with import <nixpkgs> {};
let
  my-python-packages = python-packages: with python-packages; [
    pandas
    requests
  ];
  python-with-my-packages = python3.withPackages my-python-packages;
in mkShell {
  buildInputs = [
    python-with-my-packages
  ];
}
```
which produces
```text
[alice@applePrincess:/tmp/example]$ nix-shell --pure
this derivation will be built:
  /nix/store/l05rgrw2gwxcb3cpyz175f5l6d8qz8l5-python3-3.8.8-env.drv
these 21 paths will be fetched (49.38 MiB download, 291.18 MiB unpacked):
  /nix/store/56ncqwrhx3f6xfpal4k70f8ni8b86ry2-python3.8-numpy-1.19.1
  /nix/store/7bjcygchy1qc5h23ihafl69dl36435dx-python3.8-et_xmlfile-1.0.1
  /nix/store/82lv93djq2kv9z1qc4lpxa7709fhh6vk-python3.8-pandas-1.1.1
  /nix/store/bzhwxhki4lh4g2ljhvfqcaa65njaad5g-python3.8-xlrd-1.2.0
  /nix/store/h5955s62wzfp92hswc4sissqh7450b0j-python3.8-scipy-1.5.2
  /nix/store/hmgnc9100kzb64xyixxs61dnpzqn5jm5-hdf5-1.10.6
  /nix/store/hwjcxgh86fcqjp093g1w3yw7hdppkyv7-python3.8-openpyxl-3.0.5
  /nix/store/imyizdkaszqsafhldr9wg89wsyf8mlgb-blas-3-dev
  /nix/store/jazbdaynlrcsvx8ffj2d7dk075x7a9a3-python3.8-jdcal-1.4.1
  /nix/store/lryv580dc7mrkh4mdp8zg159j80zdfjf-blas-3
  /nix/store/ls5mb9swbzj7mkxljkbrmkn3r1mnvb96-python3.8-lxml-4.6.3
  /nix/store/p4iy3jibxl5slqw4srw1r61xmxxjdb9q-python3.8-beautifulsoup4-4.9.1
  /nix/store/pw7vpy2x39sc50ydmqf2klqaymi51cqf-python3.8-SQLAlchemy-1.3.19
  /nix/store/q9x01xl1cmips9vh3ccji7f8mdxwdh53-lapack-3-dev
  /nix/store/rbds49rivnqhsprgk0gvcnak0w9n1p6a-python3.8-Bottleneck-1.3.2
  /nix/store/vz1dmbf1jfd2kdqr64451a7g0n8hj9jz-lapack-3
  /nix/store/wms4ig88n8w0kndibd0k55jgm1q6x7vf-c-blosc-1.20.0
  /nix/store/xnk3zyrzinbdh8k2s9qb56kdwfgs76kw-python3.8-tables-3.6.1
  /nix/store/xp866w89l80w30qi3ii0y25rzw7yjlj4-python3.8-soupsieve-2.0.1
  /nix/store/z5frgf1g3f2jz99mxmxpxj8k9rbn6jc4-python3.8-xlwt-1.3.0
  /nix/store/zp8gwfp3dh1x11wa23mcfzsblcr9zhsv-python3.8-numexpr-2.7.1
copying path '/nix/store/wms4ig88n8w0kndibd0k55jgm1q6x7vf-c-blosc-1.20.0' from 'https://cache.nixos.org'...
copying path '/nix/store/pw7vpy2x39sc50ydmqf2klqaymi51cqf-python3.8-SQLAlchemy-1.3.19' from 'https://cache.nixos.org'...
copying path '/nix/store/7bjcygchy1qc5h23ihafl69dl36435dx-python3.8-et_xmlfile-1.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jazbdaynlrcsvx8ffj2d7dk075x7a9a3-python3.8-jdcal-1.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ls5mb9swbzj7mkxljkbrmkn3r1mnvb96-python3.8-lxml-4.6.3' from 'https://cache.nixos.org'...
copying path '/nix/store/xp866w89l80w30qi3ii0y25rzw7yjlj4-python3.8-soupsieve-2.0.1' from 'https://cache.nixos.org'...
copying path '/nix/store/bzhwxhki4lh4g2ljhvfqcaa65njaad5g-python3.8-xlrd-1.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/z5frgf1g3f2jz99mxmxpxj8k9rbn6jc4-python3.8-xlwt-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/lryv580dc7mrkh4mdp8zg159j80zdfjf-blas-3' from 'https://cache.nixos.org'...
copying path '/nix/store/hmgnc9100kzb64xyixxs61dnpzqn5jm5-hdf5-1.10.6' from 'https://cache.nixos.org'...
copying path '/nix/store/vz1dmbf1jfd2kdqr64451a7g0n8hj9jz-lapack-3' from 'https://cache.nixos.org'...
copying path '/nix/store/p4iy3jibxl5slqw4srw1r61xmxxjdb9q-python3.8-beautifulsoup4-4.9.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hwjcxgh86fcqjp093g1w3yw7hdppkyv7-python3.8-openpyxl-3.0.5' from 'https://cache.nixos.org'...
copying path '/nix/store/q9x01xl1cmips9vh3ccji7f8mdxwdh53-lapack-3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/imyizdkaszqsafhldr9wg89wsyf8mlgb-blas-3-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/56ncqwrhx3f6xfpal4k70f8ni8b86ry2-python3.8-numpy-1.19.1' from 'https://cache.nixos.org'...
copying path '/nix/store/rbds49rivnqhsprgk0gvcnak0w9n1p6a-python3.8-Bottleneck-1.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/zp8gwfp3dh1x11wa23mcfzsblcr9zhsv-python3.8-numexpr-2.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/h5955s62wzfp92hswc4sissqh7450b0j-python3.8-scipy-1.5.2' from 'https://cache.nixos.org'...
copying path '/nix/store/xnk3zyrzinbdh8k2s9qb56kdwfgs76kw-python3.8-tables-3.6.1' from 'https://cache.nixos.org'...
copying path '/nix/store/82lv93djq2kv9z1qc4lpxa7709fhh6vk-python3.8-pandas-1.1.1' from 'https://cache.nixos.org'...
building '/nix/store/l05rgrw2gwxcb3cpyz175f5l6d8qz8l5-python3-3.8.8-env.drv'...
created 329 symlinks in user environment

[nix-shell:/tmp/example]$ python3
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 9.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import requests
>>> 
```
