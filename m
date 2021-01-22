From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] python3Packages.virtualenv: 20.2.1 -> 20.3.1
Date: Fri, 22 Jan 2021 11:42:12 +0000
Message-ID: <109930.c765343327@nixpkgs.nixlore.dev>
In-Reply-To: <109930@nixpkgs.nixlore.dev>
References: <109930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109930#issuecomment-765343327
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the python37 fix is easy enough, as that's not built by hydra, just need to pin the version for python<3.8

If we use `xonsh.override { python3Packages = python.pkgs }` in `virtualenv`, that would only work for Python versions for which we can build xonsh, which excludes Python 2.7.
Hence I suggest simply adding `disabledTests = [ "test_xonsh" ];` and removing `xonsh` from `checkInputs`.
