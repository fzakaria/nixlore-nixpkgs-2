From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.lookatme: reintroduce at 2.5.0
Date: Fri, 06 Jan 2023 19:16:25 +0000
Message-ID: <209302.c1374027225@nixpkgs.nixlore.dev>
In-Reply-To: <209302@nixpkgs.nixlore.dev>
References: <209302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209302#issuecomment-1374027225
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lookatme` fails to build for Python versions < 3.10 with the following error and I have no idea how to get rid of it.
I've looked for the solution for longer then I'd like to admit, but I cannot understand why the Python 3.8 and 3.9 environments do not include setuptools :exploding_head:

    error: builder for '/nix/store/lj1fn76fipyklpiwqwynqpmdp2kf35nd-python3.9-lookatme-2.5.0.drv' failed with exit code 1;
           last 10 log lines:
           > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tox.ini
           > patching sources
           > configuring
           > no configure script, doing nothing
           > building
           > Executing setuptoolsBuildPhase
           > Traceback (most recent call last):
           >   File "/build/source/nix_run_setup", line 3, in <module>
           >     import setuptools
           > ModuleNotFoundError: No module named 'setuptools'
           For full logs, run 'nix log /nix/store/lj1fn76fipyklpiwqwynqpmdp2kf35nd-python3.9-lookatme-2.5.0.drv'.
