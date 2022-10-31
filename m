From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python311Packages.httpx fails to build
Date: Mon, 31 Oct 2022 10:55:55 +0000
Message-ID: <198533.c1296918471@nixpkgs.nixlore.dev>
In-Reply-To: <198533@nixpkgs.nixlore.dev>
References: <198533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198533#issuecomment-1296918471
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does seem like your change fixes the original error, but indeed there are indeed new errors which should get addressed by the PRs you mentioned.
```console
~
[I] ➜ nix build --no-link github:nixos/nixpkgs/6dbc4d9fba4fba735ba8018f091a54a38c7a6c1c#python311Packages.httpx
error: builder for '/nix/store/vzb44q0xr689rq4jz5c4p3g2fmn4z16i-python3.11-pytest-subtests-0.8.0.drv' failed with exit code 1;
       last 10 log lines:
       > AssertionError: 1 != 0
       >
       > ----------------------------------------------------------------------
       > Ran 1 test in 0.001s
       >
       > FAILED (failures=2)
       > =========================== short test summary info ============================
       > FAILED tests/test_subtests.py::TestSubTest::test_simple_terminal_normal[unittest]
       > FAILED tests/test_subtests.py::TestSubTest::test_simple_terminal_verbose[unittest]
       > ============== 2 failed, 13 passed, 6 skipped, 5 xfailed in 1.20s ==============
       For full logs, run 'nix log /nix/store/vzb44q0xr689rq4jz5c4p3g2fmn4z16i-python3.11-pytest-subtests-0.8.0.drv'.
error: 1 dependencies of derivation '/nix/store/imwznrhvj1w86vb8f676x1nz5hwrwbxk-python3.11-cryptography-38.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mydl86rqn9q8c66p8mgc758bzp9hyvsd-python3.11-tzdata-2022.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1wc2pqd9w16w52zkdd8lxkxyw2wmxi5k-django_3_set_zoneinfo_dir.patch.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8v5dhv1hwd9msgi1ma0w09cdgicpdqgw-python3.11-pyopenssl-22.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/h6ghlhm262b3dyqkqi46fsp7hcy6pkrp-python3.11-trustme-0.9.0.drv' failed to build
error (ignored): error: cannot unlink '/tmp/nix-build-python3.11-pytest-rerunfailures-10.2.drv-0/pytest-of-nixbld/pytest-0': Directory not empty
error: 1 dependencies of derivation '/nix/store/jh88ir5gd7ak3bnqyxmnbdmkw8f87f3m-python3.11-httpx-0.23.0.drv' failed to build
```
