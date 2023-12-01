From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: build wheels in separate derivation
Date: Fri, 01 Dec 2023 22:49:52 +0000
Message-ID: <170577.c1836881855@nixpkgs.nixlore.dev>
In-Reply-To: <170577@nixpkgs.nixlore.dev>
References: <170577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170577#issuecomment-1836881855
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A few thoughts:

- This likely has _massive_ positive performance impact if done right.

We could possibly get rid of the idiom of `packageOverrides`.
`python.override { packageOverrides = ...; }` is very expensive because it rebootstraps the python set every time.

We'd also not have to rebuild just because runtime deps change. This would mean _far_ less rebuilds for Python going forward.

- It probably means giving up on `python3Packages.requests` giving you a usable package

Shells looking like
``` nix
let
  pkgs = import <nixpkgs> {};
  inherit (pkgs) python3Packages;
in
pkgs.mkShell {
  packages = [
    python3Packages.requests
  ];
}
```
are common, but are relying on a bad practice.

The mechanism that makes `requests` actually importable in this case is setup hook propagation adding `requests` to `$PYTHONPATH`.
`$PYTHONPATH` is problematic for many reasons and composes poorly. This is already an anti-pattern.
When splitting the wheel build it also implies removing the setup hook from the separated derivation, breaking this workflow.

Things like `withPackages` could walk the list of required python modules in the Nix evaluation instead

- Unifying of `dependencies`/`optional-dependencies`
Python runtime inputs no longer being build inputs means that we would want to unify the structure of Python dependencies:
``` nix
  passthru.dependencies = [
    brotlicffi
    certifi
    charset-normalizer
    idna
    urllib3
  ];

  passthru.optional-dependencies = {
    security = [];
    socks = [
      pysocks
    ];
    use_chardet_on_py3 = [
      chardet
    ];
  };
```
