From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.Pyro4: Fix tests on darwin
Date: Sat, 02 Jan 2021 19:33:16 +0000
Message-ID: <108253.rc550913274@nixpkgs.nixlore.dev>
In-Reply-To: <108253.patch.724abf2a02b8@nixpkgs.nixlore.dev>
References: <108253@nixpkgs.nixlore.dev> <108253.patch.724abf2a02b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108253#discussion_r550913274
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyro4/default.nix b/pkgs/development/python-modules/pyro4/default.nix
> @@ -32,10 +32,15 @@ buildPythonPackage rec {
> [...]
>    # add testsupport.py to PATH
>    preCheck = "PYTHONPATH=tests/PyroTests:$PYTHONPATH";
> +
>    # ignore network related tests, which fail in sandbox
> -  pytestFlagsArray = [ "--ignore=tests/PyroTests/test_naming.py" ];
> +  pytestFlagsArray = [ "--ignore=tests/PyroTests/test_naming.py" ]
> +  # test hangs on darwin with sandbox enabled
> +    ++ lib.optionals stdenv.isDarwin [ "--ignore=PyroTests/test_daemon.py" ];

Maybe it is possible to use `disabledTests` instead?

```suggestion
  disabledTests = [
    "test_naming"
  ] ++ lib.optionals stdenv.isDarwin [
    "test_daemon"  # test hangs on darwin with sandbox enabled
  ];
```
