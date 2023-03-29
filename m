From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psautohint: Disable flaky test_hashmap_old_version test
Date: Wed, 29 Mar 2023 13:27:19 +0000
Message-ID: <222731.r1363105788@nixpkgs.nixlore.dev>
In-Reply-To: <222731@nixpkgs.nixlore.dev>
References: <222731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222731#pullrequestreview-1363105788
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

can't repro with 24 cores but with `--cores 1` the failure of `test_hashmap_old_version`  reproduces basically everytime

`repeat 10 nix build ".#python3Packages.psautohint" --rebuild --cores 1`
```
python3.10-psautohint> [gw0] [ 63%] FAILED tests/integration/test_hint.py::test_hashmap_old_version
python3.10-psautohint> =================================== FAILURES ===================================
python3.10-psautohint> ___________________________ test_hashmap_old_version ___________________________
python3.10-psautohint> [gw0] linux -- Python 3.10.10 /nix/store/0n4y44dnaxafqs7cg625aldrb152x7bx-python3-3.10.10/bin/python3.10
python3.10-psautohint> tmpdir = local('/build/pytest-of-nixbld/pytest-0/popen-gw0/test_hashmap_old_version0')
python3.10-psautohint> caplog = <_pytest.logging.LogCaptureFixture object at 0x7ffff46e1cc0>
python3.10-psautohint>     def test_hashmap_old_version(tmpdir, caplog):
python3.10-psautohint>         caplog.set_level(logging.INFO)
python3.10-psautohint>         path = "%s/dummy/hashmap_old_version.ufo" % DATA_DIR
python3.10-psautohint>         out = str(tmpdir / basename(path)) + ".out"
python3.10-psautohint>         options = Options(path, out)
python3.10-psautohint>         hintFiles(options)
python3.10-psautohint>         msgs = [r.getMessage() for r in caplog.records]
python3.10-psautohint> >       assert "Updating hash map: was older version" in msgs
python3.10-psautohint> E       AssertionError: assert 'Updating hash map: was older version' in ['Hinting font tests/integration/data/dummy/hashmap_old_version.ufo. Start time: Wed Mar 29 13:24:51 2023.', 'Done wi
th font tests/integration/data/dummy/hashmap_old_version.ufo. End time: Wed Mar 29 13:24:51 2023.']
python3.10-psautohint> tests/integration/test_hint.py:293: AssertionError
```
couldn't repro the no_version

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
