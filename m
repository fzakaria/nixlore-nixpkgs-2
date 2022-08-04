From: "wesnel" <wesnel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.roundrobin: init at 0.0.4
Date: Thu, 04 Aug 2022 17:38:31 +0000
Message-ID: <185087.c1205569348@nixpkgs.nixlore.dev>
In-Reply-To: <185087@nixpkgs.nixlore.dev>
References: <185087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185087#issuecomment-1205569348
X-GitHub-Login: wesnel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a [test file](https://github.com/linnik/roundrobin/blob/master/test.py) in the repo. Could you check if the tests could be executed?

_edit: ignore my comment below. i learned in a different discussion about a way to do the checkPhase for python packages. i've just implemented that here._

@fabaff the tests do seem to get executed when i build it locally (see excerpt from my `stdout` below). if you think it would be preferable to add a custom `checkPhase`, though, i'd be happy to do that. i saw in some documentation that that may be best practices for python packages anyways.

```
➜  nix-build -A 'python39Packages.roundrobin' .
this derivation will be built:
  /nix/store/cycdlr6xywygxfhpi8vbbh8fzw86g6g2-python3.9-roundrobin-0.0.2.drv
building '/nix/store/cycdlr6xywygxfhpi8vbbh8fzw86g6g2-python3.9-roundrobin-0.0.2.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
...
pythonImportsCheckPhase
Executing pythonImportsCheckPhase
setuptoolsCheckPhase
Executing setuptoolsCheckPhase
running test
WARNING: Testing via this command is deprecated and will be removed in a future version. Users looking for a generic test entry point independent of test runner are encouraged to use tox.
running egg_info
writing roundrobin.egg-info/PKG-INFO
writing dependency_links to roundrobin.egg-info/dependency_links.txt
writing top-level names to roundrobin.egg-info/top_level.txt
reading manifest file 'roundrobin.egg-info/SOURCES.txt'
reading manifest template 'MANIFEST.in'
warning: manifest_maker: MANIFEST.in, line 1: unknown action 'LICENSE'

adding license file 'LICENSE'
writing manifest file 'roundrobin.egg-info/SOURCES.txt'
running build_ext
test_basic (test.WeightCase) ... ok
test_smooth (test.WeightCase) ... ok
test_weighted (test.WeightCase) ... ok
test_weighted_not_smooth (test.WeightCase) ... ok

----------------------------------------------------------------------
Ran 4 tests in 0.001s

OK
Finished executing setuptoolsCheckPhase
/nix/store/g9hh5vqbwb584b0kxxrb1kx9zvisj278-python3.9-roundrobin-0.0.2
```
