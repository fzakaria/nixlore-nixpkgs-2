From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Python updates 2022-02-15
Date: Thu, 03 Mar 2022 17:18:20 +0000
Message-ID: <160067.c1058285675@nixpkgs.nixlore.dev>
In-Reply-To: <160067@nixpkgs.nixlore.dev>
References: <160067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160067#issuecomment-1058285675
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect claims that 5c09870c0244bbcf47a84f379e05bf10c7aa3f0d `python3Packages.setuptools: 57.2.0 -> 60.8.2` broke tests for `python3Packages.scikit-build` in `staging`:
```
$ nix build -f. python3Packages.scikit-build -L
...
python3.9-scikit-build> tests/test_command_line.py::test_hide_listing[True-sdist] FAILED         [ 26%]
python3.9-scikit-build> tests/test_command_line.py::test_hide_listing[True-bdist_wheel] FAILED   [ 27%]
...
python3.9-scikit-build> =================================== FAILURES ===================================
python3.9-scikit-build> ________________________ test_hide_listing[True-sdist] _________________________
python3.9-scikit-build> action = 'sdist', hide_listing = True
python3.9-scikit-build> capfd = <_pytest.capture.CaptureFixture object at 0x7ffff495b1f0>
python3.9-scikit-build>     @pytest.mark.parametrize("action", ['sdist', 'bdist_wheel'])
python3.9-scikit-build>     @pytest.mark.parametrize("hide_listing", [True, False])
python3.9-scikit-build>     def test_hide_listing(action, hide_listing, capfd):
python3.9-scikit-build>         cmd = [action]
python3.9-scikit-build>         if hide_listing:
python3.9-scikit-build>             cmd.insert(0, "--hide-listing")
python3.9-scikit-build>         @project_setup_py_test("test-hide-listing", cmd, verbose_git=False, disable_languages_test=True)
python3.9-scikit-build>         def run():
python3.9-scikit-build>             pass
python3.9-scikit-build>         run()
python3.9-scikit-build>         out, _ = capfd.readouterr()
python3.9-scikit-build>         if hide_listing:
python3.9-scikit-build> >           assert to_platform_path("bonjour/__init__.py") not in out
python3.9-scikit-build> E           AssertionError: assert 'bonjour/__init__.py' not in 'running sdi... under it)\n'
python3.9-scikit-build> E             'bonjour/__init__.py' is contained here:
python3.9-scikit-build> E               running sdist
python3.9-scikit-build> E               running generate_source_manifest
python3.9-scikit-build> E               running check
python3.9-scikit-build> E               reading manifest file 'MANIFEST'
python3.9-scikit-build> E               creating hello-1.2.3
python3.9-scikit-build> E               creating hello-1.2.3/bonjour...
python3.9-scikit-build> E
python3.9-scikit-build> E             ...Full output truncated (19 lines hidden), use '-vv' to show
python3.9-scikit-build> _          = "hint: Using 'master' as the name for the initial branch. This default branch name\nhint: is subject to change. To con...d meta-data: url\n\nwarning: check: missing meta-data: if 'author' supplied, 'author_email' should be supplied too\n\n"
python3.9-scikit-build> action     = 'sdist'
python3.9-scikit-build> capfd      = <_pytest.capture.CaptureFixture object at 0x7ffff495b1f0>
python3.9-scikit-build> cmd        = ['--hide-listing', 'sdist']
python3.9-scikit-build> hide_listing = True
python3.9-scikit-build> out        = "running sdist\nrunning generate_source_manifest\nrunning check\nreading manifest file 'MANIFEST'\ncreating hello-1.2....nd adding 'hello-1.2.3' to it\ncreating dist\nCreating tar archive\nremoving 'hello-1.2.3' (and everything under it)\n"
python3.9-scikit-build> run        = <function test_hide_listing.<locals>.run at 0x7ffff46da310>
python3.9-scikit-build> tests/test_command_line.py:176: AssertionError
...
python3.9-scikit-build> FAILED tests/test_command_line.py::test_hide_listing[True-sdist] - AssertionE...
python3.9-scikit-build> FAILED tests/test_command_line.py::test_hide_listing[True-bdist_wheel] - asse...
```
