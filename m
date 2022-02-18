From: "ozkutuk" <ozkutuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python38Packages.fastapi is broken
Date: Fri, 18 Feb 2022 17:58:26 +0000
Message-ID: <160333.c1044927853@nixpkgs.nixlore.dev>
In-Reply-To: <160333@nixpkgs.nixlore.dev>
References: <160333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160333#issuecomment-1044927853
X-GitHub-Login: ozkutuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on master or unstable, can you try out the following and see if it works for you?
```sh
nix-shell -I nixpkgs=channel:nixpkgs-unstable -p "python38.withPackages (ps: [ ps.fastapi ])" --run python
```
It should drop you into a python REPL with `fastapi` available:
```sh
$ nix-shell -I nixpkgs=channel:nixpkgs-unstable -p "python38.withPackages (ps: [ ps.fastapi ])" --run python
Python 3.8.12 (default, Aug 30 2021, 16:42:10) 
[GCC 10.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import fastapi
>>>
```
