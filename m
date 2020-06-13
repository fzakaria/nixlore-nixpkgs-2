From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: recompile bytecode for reproducibility
Date: Sat, 13 Jun 2020 07:20:38 +0000
Message-ID: <90208.c643583566@nixpkgs.nixlore.dev>
In-Reply-To: <90208@nixpkgs.nixlore.dev>
References: <90208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90208#issuecomment-643583566
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, now we have another failure
```
$ nix-build -A python2.pkgs.setuptools
...
option -j not recognized
usage: python compileall.py [-l] [-f] [-q] [-d destdir] [-x regexp] [-i list] [directory|file ...]

arguments: zero or more file and directory names to compile; if no arguments given,
           defaults to the equivalent of -l sys.path

options:
-l: don't recurse into subdirectories
-f: force rebuild even if timestamps are up-to-date
-q: output only error messages
-d destdir: directory to prepend to file paths for use in compile-time tracebacks and in
            runtime tracebacks in cases where the source file is unavailable
-x regexp: skip files matching the regular expression regexp; the regexp is searched for
           in the full path of each file considered for compilation
-i file: add all the files and directories listed in file to the list considered for
         compilation; if "-", names are read from stdin
builder for '/nix/store/9hrz8wjl5ij1psq4b47yj0gbc4w3p3wm-python2.7-setuptools-44.0.0.drv' failed with exit code 1

```
Seems like Python 2 version does not have -j
