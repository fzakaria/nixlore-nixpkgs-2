From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ocrmypdf: remove meta.platforms
Date: Fri, 19 Nov 2021 22:55:55 +0000
Message-ID: <145954.c974525455@nixpkgs.nixlore.dev>
In-Reply-To: <145954@nixpkgs.nixlore.dev>
References: <145954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145954#issuecomment-974525455
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same tests fails as on ofborg:
```
============================= test session starts ==============================
platform darwin -- Python 3.9.6, pytest-6.2.5, py-1.10.0, pluggy-1.0.0
rootdir: /private/tmp/nix-build-python3.9-ocrmypdf-12.7.2.drv-0/source, configfile: pyproject.toml, testpaths: tests
plugins: xdist-2.4.0, forked-1.3.0
gw0 [321] / gw1 [321] / gw2 [321] / gw3 [321] / gw4 [321] / gw5 [321] / gw6 [321] / gw7 [321]m
...x..s......................................s.F.......s.ss............. [ 22%]
..........sss...........ss....................s......................... [ 44%]
.....................s...s......................................ss...... [ 67%]
..ssssssssssssss............ss....ss.........................s.......... [ 89%]
...............................ss                                        [100%]
=================================== FAILURES ===================================
_______________________________ test_error_trap ________________________________
[gw5] darwin -- Python 3.9.6 /nix/store/jkfriidvazhzbm941q8m46397q8amnqs-python3-3.9.6/bin/python3.9

    @pytest.mark.skipif(
        lp.get_leptonica_version() < 'leptonica-1.79.0',
        reason="test not reliable on all platforms for old leptonica",
    )
    def test_error_trap():
        with pytest.raises(lp.LeptonicaError, match=r"Error in pixReadMem"):
            with lp._LeptonicaErrorTrap():
>               lp.Pix(lp.lept.pixReadMem(lp.ffi.NULL, 0))

tests/test_lept.py:96:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

self = <[AttributeError("'Pix' object has no attribute '_cdata'") raised in repr()] Pix object at 0x106993fd0>
cdata = <cdata 'struct Pix *' NULL>

    def __init__(self, cdata):
        if not cdata:
>           raise ValueError('Tried to wrap a NULL ' + self.LEPTONICA_TYPENAME)
E           ValueError: Tried to wrap a NULL PIX

/nix/store/hp617msf8sm8nsy8dlnjsi7in4j96i17-python3.9-ocrmypdf-12.7.2/lib/python3.9/site-packages/ocrmypdf/leptonica.py:260: ValueError
----------------------------- Captured stderr call -----------------------------
Error in pixReadMem: data not defined
------------------------------ Captured log call -------------------------------
WARNING  ocrmypdf.leptonica:leptonica.py:150
=========================== short test summary info ============================
FAILED tests/test_lept.py::test_error_trap - ValueError: Tried to wrap a NULL...
======= 1 failed, 283 passed, 36 skipped, 1 xfailed in 60.89s (0:01:00) ========
error: builder for '/nix/store/jnqw197p6irig4dx9mg0ri51045njbxi-python3.9-ocrmypdf-12.7.2.drv' failed with exit code 1
```
