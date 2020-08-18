From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.sopel: 7.0.5 -> 7.0.6
Date: Tue, 18 Aug 2020 02:59:08 +0000
Message-ID: <95689.c675220146@nixpkgs.nixlore.dev>
In-Reply-To: <95689@nixpkgs.nixlore.dev>
References: <95689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95689#issuecomment-675220146
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Here's what I think is happening:

1. Nix builds sopel package
2. Nix installs sopel package to $out
3. checkPhase runs ``pytest`` in $sourceRoot
4. Pytest finds "tests" in ./sopel && ./test. "Test" in ./sopel is a mistake due to naming convention, ``test_tools.py`` registers as a file that ``pytest`` wants to run (matches ``test_*.py`` pattern). This part could be fixed by running ``pytest ./test`` in ``checkPhase``.
5. __file__ conflict is due to finding ``sopel/test_tools.py`` in two file locations: $out/.../sopel, and $sourceRoot (actually $TMP/$sourceRoot)/sopel/...

An aside, I generally recommend using ``pytestCheckHook``:

```nix
{
...
, pytestCheckHook
, ...
}:

buildPythonPackage {
  checkInputs = [ pytestCheckHook];
  pytestFlagsArray = [ "./test" ]; # prevent finding "test" in ./sopel/test_tools.py
}
```

If that doesn't work, my other suggestion is make a temp dir and move the tests to that:

```nix
(using pytestCheckHook as above)
preCheck = ''
  export TESTDIR=$(mktemp -d)
  cp -r ./test $TESTDIR
  pushd $TESTDIR
'';
postCheck = "popd";
