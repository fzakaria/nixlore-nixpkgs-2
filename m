From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hdfs: init at 2.5.8
Date: Thu, 30 Sep 2021 00:30:26 +0000
Message-ID: <137713.c930645664@nixpkgs.nixlore.dev>
In-Reply-To: <137713@nixpkgs.nixlore.dev>
References: <137713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137713#issuecomment-930645664
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on Darwin because of #137678:

```
 nixpkgs-review pr 137713
$ git -c fetch.prune=false fetch --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/137713/head:refs/nixpkgs-review/1
remote: Enumerating objects: 9, done.
remote: Counting objects: 100% (6/6), done.
remote: Total 9 (delta 5), reused 5 (delta 5), pack-reused 3
Unpacking objects: 100% (9/9), 46.71 KiB | 810.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
 + 2dfffe79b2e...a4d96cd808f master                -> refs/nixpkgs-review/0  (forced update)
 + b93b2a2c21f...e3ae16550b1 refs/pull/137713/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /Users/smancill/.cache/nixpkgs-review/pr-137713/nixpkgs a4d96cd808f13d924988938ecf9a46b2a2787fa3
Preparing worktree (detached HEAD a4d96cd808f)
Updating files: 100% (28104/28104), done.
HEAD is now at a4d96cd808f Merge pull request #139674 from mweinelt/python/clevercsv
$ nix-env --option system x86_64-darwin -f /Users/smancill/.cache/nixpkgs-review/pr-137713/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff e3ae16550b1a49fba50fea1a225637217f8b5a35
Auto-merging pkgs/top-level/python-packages.nix
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-darwin -f /Users/smancill/.cache/nixpkgs-review/pr-137713/nixpkgs -qaP --xml --out-path --show-trace --meta
2 packages added:
python38Packages.hdfs (init at 2.5.8) python39Packages.hdfs (init at 2.5.8)

$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/smancill/.cache/nixpkgs-review/pr-137713/build.nix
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
       > ======================== 3 failed, 514 passed in 1.97s =========================
       For full logs, run 'nix log /nix/store/ib9vjgbxjah5668y0wbx9d7v3mspjzx5-python3.8-beautifulsoup4-4.10.0.drv'.
error: 1 dependencies of derivation '/nix/store/gfy98yssd5q9k31acbd6szmn6j3457qp-python3.8-pandas-1.3.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qa29p8xzl0rg7fjb2k8jbb4blkq29bgx-python3.8-fastavro-1.4.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vi21p4zb57xgjc16ifq32z6xliih6ryk-python3.8-hdfs-2.5.8.drv' failed to build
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
       > ======================== 3 failed, 514 passed in 2.83s =========================
       For full logs, run 'nix log /nix/store/vq9nm18v7qp5mjpg1487qnjpwq4pmqsm-python3.9-beautifulsoup4-4.10.0.drv'.
error: 1 dependencies of derivation '/nix/store/j7g7l6q0phgj59jza1csaqv1as1pzl53-python3.9-pandas-1.3.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rwry5hxb034skjn7xqzqp3a7w6n6d29d-python3.9-fastavro-1.4.4.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dwzg5i8f7jy14cq6y51ixj61p8lyzxym-python3.9-hdfs-2.5.8.drv' failed to build
error: 2 dependencies of derivation '/nix/store/2h41fl995n06mglijfp4hndb3lcg22nj-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/137713

2 packages failed to build:
python38Packages.hdfs python39Packages.hdfs

error: build log of '/nix/store/vi21p4zb57xgjc16ifq32z6xliih6ryk-python3.8-hdfs-2.5.8.drv' is not available
error: build log of '/nix/store/8ymz34hb8ckfc3v05zlwq78akvamrc3y-python3.8-hdfs-2.5.8' is not available
error: build log of '/nix/store/dwzg5i8f7jy14cq6y51ixj61p8lyzxym-python3.9-hdfs-2.5.8.drv' is not available
error: build log of '/nix/store/05957yw0fi56fpwgi842bj5sfgzlbsz4-python3.9-hdfs-2.5.8' is not available
```
