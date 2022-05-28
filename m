From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pikepdf: fix build on aarch64-darwin
Date: Sat, 28 May 2022 23:45:34 +0000
Message-ID: <175207.c1140344684@nixpkgs.nixlore.dev>
In-Reply-To: <175207@nixpkgs.nixlore.dev>
References: <175207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175207#issuecomment-1140344684
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ocrmypdf is failing due to `PermissionError: [Errno 1] Operation not permitted` running one of its tests.

```
______________________ test_unpaper_args_invalid_filename ______________________
[gw5] darwin -- Python 3.10.4 /nix/store/9ds1mv2cpdii4nv56jszcsfgk0lc0r6m-python3-3.10.4/bin/python3.10
resources = PosixPath('/private/tmp/nix-build-python3.10-ocrmypdf-13.4.5.drv-0/source/tests/resources')
outpdf = PosixPath('/private/tmp/nix-build-python3.10-ocrmypdf-13.4.5.drv-0/pytest-of-_nixbld1/pytest-0/popen-gw5/test_unpaper_args_invalid_file0/out.pdf')

    @needs_unpaper
    def test_unpaper_args_invalid_filename(resources, outpdf):
        p = run_ocrmypdf(
            resources / "skew.pdf",
            outpdf,
            "-c",
            "--unpaper-args",
            "/etc/passwd",
            '--plugin',
            'tests/plugins/tesseract_noop.py',
        )
>       assert "No filenames allowed" in p.stderr
E       assert 'No filenames allowed' in 'Traceback (most recent call last):\n  File "/nix/store/9ds1mv2cpdii4nv56jszcsfgk0lc0r6m-python3-3.10.4/lib/python3.10...-packages/ocrmypdf/_>
E        +  where 'Traceback (most recent call last):\n  File "/nix/store/9ds1mv2cpdii4nv56jszcsfgk0lc0r6m-python3-3.10.4/lib/python3.10...-packages/ocrmypdf/__main__.py", line 38, i>

tests/test_unpaper.py:88: AssertionError
```
