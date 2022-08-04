From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: remove setuptools_scm_git_archive pin, mark broken
Date: Thu, 04 Aug 2022 21:28:44 +0000
Message-ID: <185127.c1205787463@nixpkgs.nixlore.dev>
In-Reply-To: <185127@nixpkgs.nixlore.dev>
References: <185127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185127#issuecomment-1205787463
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Hello!

FYI, I just saw that when I run `dvc init` on my x86_64-linux laptop, I have the following output:
```output
Traceback (most recent call last):
  File "/nix/store/bhkgqn7flwd1y5zyssny0lsyixmpgwfm-dvc-2.12.0/lib/python3.10/site-packages/dvc/cli/__init__.py", line 185, in main
    ret = cmd.do_run()
  File "/nix/store/bhkgqn7flwd1y5zyssny0lsyixmpgwfm-dvc-2.12.0/lib/python3.10/site-packages/dvc/cli/command.py", line 36, in do_run
    return self.run()
  File "/nix/store/bhkgqn7flwd1y5zyssny0lsyixmpgwfm-dvc-2.12.0/lib/python3.10/site-packages/dvc/commands/init.py", line 42, in run
    from dvc.repo import Repo
  File "/nix/store/bhkgqn7flwd1y5zyssny0lsyixmpgwfm-dvc-2.12.0/lib/python3.10/site-packages/dvc/repo/__init__.py", line 13, in <module>
    from dvc.ignore import DvcIgnoreFilter
  File "/nix/store/bhkgqn7flwd1y5zyssny0lsyixmpgwfm-dvc-2.12.0/lib/python3.10/site-packages/dvc/ignore.py", line 11, in <module>
    from dvc.fs import AnyFSPath, FileSystem, Schemes, localfs
  File "/nix/store/bhkgqn7flwd1y5zyssny0lsyixmpgwfm-dvc-2.12.0/lib/python3.10/site-packages/dvc/fs/__init__.py", line 33, in <module>
    from dvc_objects.fs.implementations.gdrive import GDriveAuthError  # noqa: F401
ImportError: cannot import name 'GDriveAuthError' from 'dvc_objects.fs.implementations.gdrive' (/nix/store/kzspjpsfk7cxbbaadzbnfc2rfd3il9cx-python3.10-dvc-objects-0.1.5/lib/python3.10/site-packages/dvc_objects/fs/implementations/gdrive.py)

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/bhkgqn7flwd1y5zyssny0lsyixmpgwfm-dvc-2.12.0/bin/.dvc-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/bhkgqn7flwd1y5zyssny0lsyixmpgwfm-dvc-2.12.0/lib/python3.10/site-packages/dvc/cli/__init__.py", line 202, in main
    ret = _log_exceptions(exc) or 255
  File "/nix/store/bhkgqn7flwd1y5zyssny0lsyixmpgwfm-dvc-2.12.0/lib/python3.10/site-packages/dvc/cli/__init__.py", line 69, in _log_exceptions
    from dvc.fs import AuthError, ConfigError, RemoteMissingDepsError
  File "/nix/store/bhkgqn7flwd1y5zyssny0lsyixmpgwfm-dvc-2.12.0/lib/python3.10/site-packages/dvc/fs/__init__.py", line 33, in <module>
    from dvc_objects.fs.implementations.gdrive import GDriveAuthError  # noqa: F401
ImportError: cannot import name 'GDriveAuthError' from 'dvc_objects.fs.implementations.gdrive' (/nix/store/kzspjpsfk7cxbbaadzbnfc2rfd3il9cx-python3.10-dvc-objects-0.1.5/lib/python3.10/site-packages/dvc_objects/fs/implementations/gdrive.py)
```
Looks like `dvc` v2.12.0 requires `dvc-data`/`dvc-objects` v0.0.16: https://github.com/iterative/dvc/blob/2.12.0/setup.cfg#L72

But the `dvc-objects` Nix package is v0.1.5 actually: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/dvc-objects/default.nix#L19

Maybe you should upgrade `dvc` to 2.14 first so that the versions of `dvc-objects` and `dvc-render` matches the dependency versions specified in `dvc`: https://github.com/iterative/dvc/blob/2.14.0/setup.cfg#L72
