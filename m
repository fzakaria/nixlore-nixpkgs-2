From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mkdocs: move to python3Packages.mkdocs and 1.2.1 -> 1.2.3
Date: Mon, 24 Jan 2022 14:46:07 +0000
Message-ID: <156347.rc790813658@nixpkgs.nixlore.dev>
In-Reply-To: <156347.rc790747786@nixpkgs.nixlore.dev>
References: <156347@nixpkgs.nixlore.dev> <156347.rc790747786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156347#discussion_r790813658
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [ "mkdocs/tests/*.py" ];
> +
> +  disabledTests = [
> +    # Don't start a test server
> +    "testing_server"

These all pass for me when using the upstream command line:

```
❯ python -m unittest discover -p '*tests.py' mkdocs/ --top-level-directory .
...............................................................................................................................................................................................................................................................................................................................................s...................................................................s.........s..................................................................................................
----------------------------------------------------------------------
Ran 512 tests in 9.098s

OK (skipped=3)
```

`setup.py test` is deprecated anyway, so I guess the only thing to do here is to override `checkPhase` with that line.
