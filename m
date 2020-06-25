From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspinel: fix build
Date: Thu, 25 Jun 2020 20:55:22 +0000
Message-ID: <90108.rc445832813@nixpkgs.nixlore.dev>
In-Reply-To: <90108.patch.ea4d9179b33c@nixpkgs.nixlore.dev>
References: <90108@nixpkgs.nixlore.dev> <90108.patch.ea4d9179b33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90108#discussion_r445832813
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspinel/default.nix b/pkgs/development/python-modules/pyspinel/default.nix
> @@ -1,15 +1,23 @@
> [...]
> +{ lib, buildPythonPackage, fetchFromGitHub
> +, future, pyserial, ipaddress
> +}:
>  
>  buildPythonPackage rec {
>    pname = "pyspinel";
> -  version = "1.0.1";
> +  version = "unstable-2020-06-19";  # no versioned release since 2018

```suggestion
  version = "unstable-2020-06-19";  # no versioned release since 2018
  disabled = isPy27;
```
```
builder for '/nix/store/22xb05zhil1mgzimjhpwb4f7xvlbmvmj-python2.7-pyspinel-unstable-2020-06-19.drv' failed with exit code 1; last 10 log lines:
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 41
      file=sys.stderr)
          ^
  SyntaxError: invalid syntax
cannot build derivation '/nix/store/0n4grwwwz1c006z03mfsd8j5ja1hzkvw-env.drv': 1 dependencies couldn't be built
```
