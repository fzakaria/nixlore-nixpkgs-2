From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: implement PEP 668
Date: Fri, 05 May 2023 16:25:05 +0000
Message-ID: <229166.c1536492715@nixpkgs.nixlore.dev>
In-Reply-To: <229166@nixpkgs.nixlore.dev>
References: <229166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229166#issuecomment-1536492715
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 3d2bdd0788d7fa05883cafc1f8c2ab29527ef4f1 `python: implement PEP 668 (#229166)` broke `python310Packages.flit` in `staging` as:

```
$ nix build --no-link -f. python310Packages.flit -L
...
python3.10-flit> =========================== short test summary info ============================
python3.10-flit> FAILED tests/test_install.py::InstallTests::test_install_data_dir - subprocess.CalledProcessError: Command '['/nix/store/02jdxqwwyx9sqqkm5zazfa...
python3.10-flit> FAILED tests/test_install.py::InstallTests::test_install_module_pep621 - subprocess.CalledProcessError: Command '['/nix/store/02jdxqwwyx9sqqkm5zazfa...
python3.10-flit> FAILED tests/test_install.py::InstallTests::test_symlink_data_dir - subprocess.CalledProcessError: Command '['/nix/store/02jdxqwwyx9sqqkm5zazfa...
python3.10-flit> FAILED tests/test_install.py::InstallTests::test_symlink_module_pep621 - subprocess.CalledProcessError: Command '['/nix/store/02jdxqwwyx9sqqkm5zazfa...
python3.10-flit> ============ 4 failed, 198 passed, 2 skipped, 1 deselected in 7.92s ============
```
