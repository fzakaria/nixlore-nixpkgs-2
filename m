From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydeck: init at 0.7.0
Date: Wed, 29 Sep 2021 23:33:20 +0000
Message-ID: <139542.c930621669@nixpkgs.nixlore.dev>
In-Reply-To: <139542@nixpkgs.nixlore.dev>
References: <139542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139542#issuecomment-930621669
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it cannot build on Darwin because of #137678.

```
$ nixpkgs-review pr 139542
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/139542/head:refs/nixpkgs-review/1
$ git worktree add /Users/smancill/.cache/nixpkgs-review/pr-139542-1/nixpkgs a4d96cd808f13d924988938ecf9a46b2a2787fa3
Preparing worktree (detached HEAD a4d96cd808f)
Updating files: 100% (28104/28104), done.
HEAD is now at a4d96cd808f Merge pull request #139674 from mweinelt/python/clevercsv
$ git merge --no-commit --no-ff 4227daf9f04df6e740a9f9f6d81197ec3ca9fd74
Auto-merging pkgs/top-level/python-packages.nix
Auto-merging maintainers/maintainer-list.nix
Automatic merge went well; stopped before committing as requested
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/smancill/.cache/nixpkgs-review/pr-139542-1/build.nix
error: builder for '/nix/store/ib9vjgbxjah5668y0wbx9d7v3mspjzx5-python3.8-beautifulsoup4-4.10.0.drv' failed with exit code 1;
       last 10 log lines:
       >         soup = self.soup(markup)
       > >       self.assertEqual('Sacr\xe9 bleu!', soup.root.string)
       > E       AttributeError: 'NoneType' object has no attribute 'string'
       >
       > bs4/testing.py:1002: AttributeError
       > =========================== short test summary info ============================
       > FAILED bs4/tests/test_lxml.py::LXMLTreeBuilderSmokeTest::test_real_hebrew_document
       > FAILED bs4/tests/test_lxml.py::LXMLTreeBuilderSmokeTest::test_smart_quotes_converted_on_the_way_in
       > FAILED bs4/tests/test_lxml.py::LXMLXMLTreeBuilderSmokeTest::test_can_parse_unicode_document
       > ======================== 3 failed, 514 passed in 1.70s =========================
       For full logs, run 'nix log /nix/store/ib9vjgbxjah5668y0wbx9d7v3mspjzx5-python3.8-beautifulsoup4-4.10.0.drv'.
error: 1 dependencies of derivation '/nix/store/gfy98yssd5q9k31acbd6szmn6j3457qp-python3.8-pandas-1.3.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qic7kl7wbvawhxsa9sczlk8mg0wrfcl8-python3.8-pydeck-0.7.0.drv' failed to build
error: builder for '/nix/store/vq9nm18v7qp5mjpg1487qnjpwq4pmqsm-python3.9-beautifulsoup4-4.10.0.drv' failed with exit code 1;
       last 10 log lines:
       >         soup = self.soup(markup)
       > >       self.assertEqual('Sacr\xe9 bleu!', soup.root.string)
       > E       AttributeError: 'NoneType' object has no attribute 'string'
       >
       > bs4/testing.py:1002: AttributeError
       > =========================== short test summary info ============================
       > FAILED bs4/tests/test_lxml.py::LXMLTreeBuilderSmokeTest::test_real_hebrew_document
       > FAILED bs4/tests/test_lxml.py::LXMLTreeBuilderSmokeTest::test_smart_quotes_converted_on_the_way_in
       > FAILED bs4/tests/test_lxml.py::LXMLXMLTreeBuilderSmokeTest::test_can_parse_unicode_document
       > ======================== 3 failed, 514 passed in 2.50s =========================
       For full logs, run 'nix log /nix/store/vq9nm18v7qp5mjpg1487qnjpwq4pmqsm-python3.9-beautifulsoup4-4.10.0.drv'.
error: 1 dependencies of derivation '/nix/store/j7g7l6q0phgj59jza1csaqv1as1pzl53-python3.9-pandas-1.3.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ar945ci8ya3xqgw67288b06852a64g08-python3.9-pydeck-0.7.0.drv' failed to build
error: 2 dependencies of derivation '/nix/store/46r37rwyj8si4xg5vv4q7qmrzi5pmlgz-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/139542

2 packages failed to build:
python38Packages.pydeck python39Packages.pydeck

error: build log of '/nix/store/qic7kl7wbvawhxsa9sczlk8mg0wrfcl8-python3.8-pydeck-0.7.0.drv' is not available
error: build log of '/nix/store/azx02r6ybv709x3gb9hcyji14s5zz3pq-python3.8-pydeck-0.7.0' is not available
error: build log of '/nix/store/ar945ci8ya3xqgw67288b06852a64g08-python3.9-pydeck-0.7.0.drv' is not available
error: build log of '/nix/store/2iz261s4g92xhpp66xxakh8nzhw0qkjw-python3.9-pydeck-0.7.0' is not available
```
