From: "micahcc" <micahcc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging] gfortran: default to same gcc version as stdenv
Date: Fri, 11 Mar 2022 18:54:12 +0000
Message-ID: <148539.c1065397607@nixpkgs.nixlore.dev>
In-Reply-To: <148539@nixpkgs.nixlore.dev>
References: <148539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148539#issuecomment-1065397607
X-GitHub-Login: micahcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a pretty big deal, this should be merged immediately. Example of an issue that can arise from this:

```
python
>>> import scipy.spatial
>>> import torch
```
```
$ pgrep -f -a python
15935 /nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/bin/python
python  15935 micahc  mem    REG  254,0   1952240 35015494 /nix/store/v4i14fk4ddy86jcw0k4s1n2d91p2m3dk-gfortran-9.3.0-lib/lib/libstdc++.so.6.0.28
$ lsof -p 15935 | grep libstd
```

```
python
>>> import torch
```

```
$ pgrep -f -a python
16636 /nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/bin/python
python  16636 micahc  mem    REG  254,0   1903088 34770303 /nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib/libstdc++.so.6.0.28
```

This means that torch when imported after scipy.spatial will get a difference libstdc++ than it was compiled with. I haven't tested everything in torch, but I can guarantee you there are bugs when this occurs. I suspect this probably happens in many places with code that is compiled with both stdenv and gfortran.
