From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: 9.7.0 -> 9.8.0
Date: Sat, 14 Oct 2023 04:24:28 +0000
Message-ID: <260313.c1762591575@nixpkgs.nixlore.dev>
In-Reply-To: <260313@nixpkgs.nixlore.dev>
References: <260313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260313#issuecomment-1762591575
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diffscope is borked from something else it seems
```
=================================== FAILURES ===================================
__________________________ test_non_unicode_filename ___________________________

capsys = <_pytest.capture.CaptureFixture object at 0x7ffee820fdc0>
tmpdir = local('/build/pytest-of-nixbld/pytest-0/test_non_unicode_filename0')

    def test_non_unicode_filename(capsys, tmpdir):
        # Bug reference: https://bugs.debian.org/898022
        path = str(tmpdir.dirpath()).encode("utf-8")
        a = os.path.join(path, b"\xf0\x28\x8c\x28")
        b = os.path.join(path, b"\xf0\x28\x8c\x29")
>       with open(a, "w"), open(b, "w"):
E       OSError: [Errno 84] Invalid or incomplete multibyte or wide character: b'/build/pytest-of-nixbld/pytest-0/\xf0(\x8c('

tests/test_main.py:168: OSError
=============================== warnings summary ===============================
../../nix/store/ksady5shy3ivdp9a7djlmn8awg19xjgl-python3.10-PyPDF2-3.0.1/lib/python3.10/site-packages/PyPDF2/__init__.py:21
  /nix/store/ksady5shy3ivdp9a7djlmn8awg19xjgl-python3.10-PyPDF2-3.0.1/lib/python3.10/site-packages/PyPDF2/__init__.py:21: DeprecationWarning: PyPDF2 is deprecated. Please move to the pypdf library instead
.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
```
