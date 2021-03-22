From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.rope: fix tests
Date: Mon, 22 Mar 2021 22:27:27 +0000
Message-ID: <117231.c804437375@nixpkgs.nixlore.dev>
In-Reply-To: <117231@nixpkgs.nixlore.dev>
References: <117231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117231#issuecomment-804437375
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange. On macos 10.14, every `python39Packages.rope` test fails with something along the lines of:
```
======================================================================
ERROR: test_adding_arguments_for_norm_args_chang_calls_with_kwords (ropetest.refactor.change_signature_test.ChangeSignatureTest)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.9-rope-0.18.0.drv-0/rope-0.18.0/ropetest/refactor/change_signature_test.py", line 15, in setUp
    self.project = testutils.sample_project()
  File "/private/tmp/nix-build-python3.9-rope-0.18.0.drv-0/rope-0.18.0/ropetest/testutils.py", line 34, in sample_project
    remove_recursively(root)
  File "/private/tmp/nix-build-python3.9-rope-0.18.0.drv-0/rope-0.18.0/ropetest/testutils.py", line 61, in remove_recursively
    _remove_recursively(path)
  File "/private/tmp/nix-build-python3.9-rope-0.18.0.drv-0/rope-0.18.0/ropetest/testutils.py", line 70, in _remove_recursively
    shutil.rmtree(path)
  File "/nix/store/895zhsk82r78zc1ayq8nbw3ygq1r55jl-python3-3.9.2/lib/python3.9/shutil.py", line 718, in rmtree
    _rmtree_safe_fd(fd, path, onerror)
  File "/nix/store/895zhsk82r78zc1ayq8nbw3ygq1r55jl-python3-3.9.2/lib/python3.9/shutil.py", line 655, in _rmtree_safe_fd
    _rmtree_safe_fd(dirfd, fullname, onerror)
  File "/nix/store/895zhsk82r78zc1ayq8nbw3ygq1r55jl-python3-3.9.2/lib/python3.9/shutil.py", line 675, in _rmtree_safe_fd
    onerror(os.unlink, fullname, sys.exc_info())
  File "/nix/store/895zhsk82r78zc1ayq8nbw3ygq1r55jl-python3-3.9.2/lib/python3.9/shutil.py", line 673, in _rmtree_safe_fd
    os.unlink(entry.name, dir_fd=topfd)
PermissionError: [Errno 13] Permission denied: 'config.py'
-------------------- >> begin captured logging << --------------------
root: DEBUG: Using /tmp/sample_project as root of the project.
--------------------- >> end captured logging << ---------------------
```
😕

Can anyone confirm?
