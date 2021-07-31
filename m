From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udocker: 1.1.3 -> 1.3.1 and make usable
Date: Sat, 31 Jul 2021 17:06:11 +0000
Message-ID: <132231.c890376098@nixpkgs.nixlore.dev>
In-Reply-To: <132231@nixpkgs.nixlore.dev>
References: <132231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132231#issuecomment-890376098
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=================================== FAILURES ===================================
____________ FakechrootEngineTestCase.test_05__get_volume_bindings _____________

self = <test_fakechroot.FakechrootEngineTestCase testMethod=test_05__get_volume_bindings>

    def test_05__get_volume_bindings(self):
        """Test05 FakechrootEngine._get_volume_bindings()."""
        ufake = FakechrootEngine(self.local, self.xmode)
        ufake.opt["vol"] = ()
        status = ufake._get_volume_bindings()
        self.assertEqual(status, ('', ''))
    
        ufake = FakechrootEngine(self.local, self.xmode)
        ufake.opt["vol"] = ("/tmp", "/bin",)
        status = ufake._get_volume_bindings()
>       self.assertEqual(status, ('', '/tmp!/tmp:/bin!/bin'))
E       AssertionError: Tuples differ: ('', '/tmp!/tmp:/usr/bin!/bin') != ('', '/tmp!/tmp:/bin!/bin')
E       
E       First differing element 1:
E       '/tmp!/tmp:/usr/bin!/bin'
E       '/tmp!/tmp:/bin!/bin'
E       
E       - ('', '/tmp!/tmp:/usr/bin!/bin')
E       ?                  ----
E       
E       + ('', '/tmp!/tmp:/bin!/bin')

tests/unit/test_fakechroot.py:152: AssertionError
=============================== warnings summary ===============================
../../../nix/store/115c8s7bvnqyj3vwws5kz1pad0dsnf0d-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/config/__init__.py:1233
  /nix/store/115c8s7bvnqyj3vwws5kz1pad0dsnf0d-python3.9-pytest-6.2.4/lib/python3.9/site-packages/_pytest/config/__init__.py:1233: PytestConfigWarning: Unknown config option: collect
  
    self._warn_or_fail_if_strict(f"Unknown config option: {key}\n")

-- Docs: https://docs.pytest.org/en/stable/warnings.html
=========================== short test summary info ============================
FAILED tests/unit/test_fakechroot.py::FakechrootEngineTestCase::test_05__get_volume_bindings
=================== 1 failed, 393 passed, 1 warning in 2.57s ===================
```
