From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyHS100: init at 0.3.5.1
Date: Sun, 02 Aug 2020 02:01:09 +0000
Message-ID: <94483.rc464020189@nixpkgs.nixlore.dev>
In-Reply-To: <94483.rc464019702@nixpkgs.nixlore.dev>
References: <94483@nixpkgs.nixlore.dev> <94483.rc464019702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94483#discussion_r464020189
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-datetime/default.nix b/pkgs/development/python-modules/click-datetime/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "click-datetime";
> +  version = "0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "click-contrib";
> +    repo = pname;
> +    rev = "0.2.0";

Except I moved to fetchFromGitHub since they don't ship the README in the package up on pypi.
```Executing setuptoolsBuildPhase
Traceback (most recent call last):
  File "nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
  File "setup.py", line 5, in <module>
    with open('README.md') as f:
FileNotFoundError: [Errno 2] No such file or directory: 'README.md'
builder for '/nix/store/8bg983isbyrrkvbzncdvs7a3fgacs6dj-python3.8-click-datetime-0.2.drv' failed with exit code 1
```
So I think this is ok as is.
