From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] black: 22.3.0 -> 22.6.0
Date: Wed, 29 Jun 2022 07:04:23 +0000
Message-ID: <179455.c1169610595@nixpkgs.nixlore.dev>
In-Reply-To: <179455@nixpkgs.nixlore.dev>
References: <179455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179455#issuecomment-1169610595
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 179455` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- deltachat-desktop
- noto-fonts-emoji
- python310Packages.mypy-boto3-builder
- python310Packages.nototools
- python310Packages.python-lsp-black
- python39Packages.nototools
- python39Packages.python-lsp-black

  17 packages built:

- black (python310Packages.black)
- black-macchiato (python310Packages.black-macchiato)
- cwltool
- python310Packages.diagrams
- python310Packages.graphql-server-core
- python310Packages.papermill
- python310Packages.ptpython
- python310Packages.pytest-black
- python310Packages.schema-salad
- python39Packages.black
- python39Packages.black-macchiato
- python39Packages.diagrams
- python39Packages.graphql-server-core
- python39Packages.papermill
- python39Packages.ptpython
- python39Packages.pytest-black
- python39Packages.schema-salad

Looks like everything falls apart in skia-pathops on:
```
Command: python /private/tmp/nix-build-python3.10-skia-pathops-0.7.2.drv-0/skia-pathops-0.7.2/src/cpp/skia-builder/skia/gn/find_xcode_sysroot.py macosx
Returned 1.
stderr:

Traceback (most recent call last):
  File "/private/tmp/nix-build-python3.10-skia-pathops-0.7.2.drv-0/skia-pathops-0.7.2/src/cpp/skia-builder/skia/gn/find_xcode_sysroot.py", line 15, in <module>
    print(subprocess.check_output(['xcrun', '--sdk', sdk, '--show-sdk-path']).decode())
  File "/nix/store/aqz4sk2zbi9gfcqgkmhyv5p258mkzvng-python3-3.10.5/lib/python3.10/subprocess.py", line 420, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
  File "/nix/store/aqz4sk2zbi9gfcqgkmhyv5p258mkzvng-python3-3.10.5/lib/python3.10/subprocess.py", line 501, in run
    with Popen(*popenargs, **kwargs) as process:
  File "/nix/store/aqz4sk2zbi9gfcqgkmhyv5p258mkzvng-python3-3.10.5/lib/python3.10/subprocess.py", line 969, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/aqz4sk2zbi9gfcqgkmhyv5p258mkzvng-python3-3.10.5/lib/python3.10/subprocess.py", line 1845, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'xcrun'
```
which is not related to this PR.
