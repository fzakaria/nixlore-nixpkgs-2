From: "exarkun" <exarkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.twisted: 20.3.0 -> 21.7.0
Date: Fri, 06 Aug 2021 22:37:41 +0000
Message-ID: <132900.c894551191@nixpkgs.nixlore.dev>
In-Reply-To: <132900@nixpkgs.nixlore.dev>
References: <132900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132900#issuecomment-894551191
X-GitHub-Login: exarkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks `thrift` because that tries to build its own python 2.7 version of twisted, and:
>
> ```
> builder for '/nix/store/a2knnv0ma7nj5sairyn3y5n32apyinlk-python2.7-Twisted-21.7.0.drv' failed with exit code 1; last 10 log lines:
>   configuring
>   no configure script, doing nothing
>   building
>   Executing setuptoolsBuildPhase
>   Traceback (most recent call last):
>     File "nix_run_setup", line 8, in <module>
>       exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
>     File "setup.py", line 10, in <module>
>       import pathlib
>   ImportError: No module named pathlib
> ```
>
> Seems 20.3.0 was the last 2.7-supporting release.

What is generally done about this in nixpkgs?  Is there a way to diverge the version in python2Packages vs python3Packages?
