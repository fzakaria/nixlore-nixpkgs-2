From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pytest-xdist: add hook to add flags
Date: Thu, 31 Mar 2022 13:16:00 +0000
Message-ID: <166486.rc839592495@nixpkgs.nixlore.dev>
In-Reply-To: <166486.patch.7653d282a04f@nixpkgs.nixlore.dev>
References: <166486@nixpkgs.nixlore.dev> <166486.patch.7653d282a04f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166486#discussion_r839592495
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
> @@ -25,9 +26,11 @@ buildPythonPackage rec {
>    buildInputs = [
>      pytest
>    ];
> -  checkInputs = [ pytestCheckHook filelock ];
> +  checkInputs = [ pytestCheckHook filelock pexpect ];
>    propagatedBuildInputs = [ execnet pytest-forked psutil ];
>  
> +  pytestFlagsArray = [ "-n $NIX_BUILD_CORES" "--forked" ]; # pytest can already use xdist at this point

I do prefer longopts in non-interactive usage and ideally one argument per line for better diffs. Same for the hook itself.

```suggestion
  pytestFlagsArray = [
    # pytest can already use xdist at this point
    "--numprocesses $NIX_BUILD_CORES"
    "--forked"
  ];
```

The `--forked` argument is apparently on the way out: https://github.com/pytest-dev/pytest-forked https://github.com/pytest-dev/pytest-xdist/blob/2bac85562b996059b152b3491d73ddbbc413318a/example/boxed.txt#L1-L7
