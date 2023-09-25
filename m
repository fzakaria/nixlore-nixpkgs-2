From: "MTRNord" <MTRNord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.apipkg` build failure on x86_64-linux as of `e3f7ddd4`
Date: Mon, 25 Sep 2023 11:35:10 +0000
Message-ID: <236949.c1733488726@nixpkgs.nixlore.dev>
In-Reply-To: <236949@nixpkgs.nixlore.dev>
References: <236949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236949#issuecomment-1733488726
X-GitHub-Login: MTRNord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi I am getting this on my arm server now as well and it makes it impossible to install or upgrade anything as the nixos switch is failing entirely now.

Edit the error output I get is:

```
error: builder for '/nix/store/rk0fq285vzx1mspdjcwnz65g9wrghbs9-python3.9-apipkg-3.0.1.drv' failed with exit code 1;
       last 10 log lines:
       > /nix/store/wz96q4vqafd47nf6y312vfcg6jiywr8x-python3.9-apipkg-3.0.1/lib/python3.9/site-packages/apipkg/_importing.py:33: ModuleNotFoundError
       > ----------------------------- Captured stdout call -----------------------------
       > {'__doc__': ('_xyz.testmodule', '__doc__'), 'mytest0': ('_xyz.testmodule', 'mytest0'), 'mytest1': ('_xyz.testmodule', 'mytest1'), 'MyTest': ('_xyz.testmodule', 'MyTest')}
       > =========================== short test summary info ============================
       > FAILED test_apipkg.py::TestRealModule::test_realmodule - ModuleNotFoundError: No module named '_xyz'
       > FAILED test_apipkg.py::TestRealModule::test_realmodule_from - ModuleNotFoundError: No module named '_xyz'
       > FAILED test_apipkg.py::TestRealModule::test_realmodule_dict_import - ModuleNotFoundError: No module named '_xyz'
       > FAILED test_apipkg.py::TestRealModule::test_realmodule___doc__ - ModuleNotFoundError: No module named '_xyz'
       > ========================= 4 failed, 40 passed in 0.86s =========================
       > /nix/store/mw4zb7nz2asmw883xr70zbb3a38agfjg-stdenv-linux/setup: line 1604: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/rk0fq285vzx1mspdjcwnz65g9wrghbs9-python3.9-apipkg-3.0.1.drv'.
error: 1 dependencies of derivation '/nix/store/n9yc922yr64farzfwxjjrqhrnp7b99zk-python3.9-execnet-1.9.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/xbhh8f7322v59ajyy94c4ns8zs4y8543-python3.9-pytest-xdist-3.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k36x2ga3kvazyy34d7vpvgz9xpxj7hfc-python3.9-build-0.10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0bmz2p4q51z72gkzxxl7p4868shq34dp-python3.9-hypothesis-6.68.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ybdzzw2vk2ynyq0cw42rlp47gdp697j2-python3.9-hypothesis-6.68.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9d1b8bwyr79w3lj3f6flpkhyp53qprhm-python3.9-pytest-randomly-3.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4x513d9qdn7kj6ir7ik5fs4a4py1hprv-python3.9-requests-2.29.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/lv2vmiwdbih7sgy03sm1habsr0qmi0wl-patroni-2.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i6z1vmn5pppkzv9ckzjknawp1jqy4k4f-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/q9d0lziisgy7bm53jr8qxv3zqckz8vlh-unit-script-patroni-start.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4fw5vplwap6fzxwk7bz3sq9nrv30sk09-nixos-system-worker-1-23.05.20230924.261abe8.drv' failed to build
```
