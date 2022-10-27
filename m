From: "senges" <senges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pip broken with strict version check
Date: Thu, 27 Oct 2022 12:15:42 +0000
Message-ID: <198059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198059
X-GitHub-Login: senges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using python package manager `pip` inside a `nixos/nix:2.11.1` docker container.
Every time a new pip version is released, pip version check breaks the whole installation process :
```
...
Message: '[present-any] %s'
Arguments: (UpgradePrompt(old='22.2.2', new='22.3'),)  
```
  Full stack trace
**Example installing `rich` package**

  ```
$  pip3 install --user rich

Collecting rich
  Using cached rich-12.6.0-py3-none-any.whl (237 kB)
Collecting pygments<3.0.0,>=2.6.0
  Using cached Pygments-2.13.0-py3-none-any.whl (1.1 MB)
Collecting commonmark<0.10.0,>=0.9.0
  Using cached commonmark-0.9.1-py2.py3-none-any.whl (51 kB)
Installing collected packages: commonmark, pygments, rich
Successfully installed commonmark-0.9.1 pygments-2.13.0 rich-12.6.0
--- Logging error ---
Traceback (most recent call last):
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_internal/utils/logging.py", line 177, in emit
    self.console.print(renderable, overflow="ignore", crop=False, style=style)
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_vendor/rich/console.py", line 1673, in print
    extend(render(renderable, render_options))
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_vendor/rich/console.py", line 1305, in render
    for render_output in iter_render:
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_internal/utils/logging.py", line 134, in __rich_console__
    for line in lines:
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_vendor/rich/segment.py", line 249, in split_lines
    for segment in segments:
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_vendor/rich/console.py", line 1283, in render
    renderable = rich_cast(renderable)
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_vendor/rich/protocol.py", line 36, in rich_cast
    renderable = cast_method()
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_internal/self_outdated_check.py", line 130, in __rich__
    pip_cmd = get_best_invocation_for_this_pip()
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_internal/utils/entrypoints.py", line 58, in get_best_invocation_for_this_pip
    if found_executable and os.path.samefile(
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/genericpath.py", line 101, in samefile
    s2 = os.stat(f2)
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/bin/pip'
Call stack:
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/bin/.pip3-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_internal/cli/main.py", line 70, in main
    return command.main(cmd_args)
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_internal/cli/base_command.py", line 101, in main
    return self._main(args)
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_internal/cli/base_command.py", line 223, in _main
    self.handle_pip_version_check(options)
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_internal/cli/req_command.py", line 190, in handle_pip_version_check
    pip_self_version_check(session, options)
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_internal/self_outdated_check.py", line 236, in pip_self_version_check
    logger.warning("[present-rich] %s", upgrade_prompt)
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/logging/__init__.py", line 1489, in warning
    self._log(WARNING, msg, args, **kwargs)
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/logging/__init__.py", line 1624, in _log
    self.handle(record)
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/logging/__init__.py", line 1634, in handle
    self.callHandlers(record)
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/logging/__init__.py", line 1696, in callHandlers
    hdlr.handle(record)
  File "/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/lib/python3.10/logging/__init__.py", line 968, in handle
    self.emit(record)
  File "/nix/store/0vixrqsg7j2m1hjyd2m7j7k58bcd8bqi-python3.10-pip-22.2.2/lib/python3.10/site-packages/pip/_internal/utils/logging.py", line 179, in emit
    self.handleError(record)
Message: '[present-rich] %s'
Arguments: (UpgradePrompt(old='22.2.2', new='22.3'),)     
  ```
### Temp fix

Running pip install with `--disable-pip-version-check` flag disables the version check and pip works as expected.

### Steps To Reproduce
Tools are installed with `nix-env` as :
```
export NIXPKGS_ALLOW_UNFREE=1
nix-channel --update
nix-env -p /out/profile -iA nixpkgs.python310
nix-env -p /out/profile -iA nixpkgs.python310Packages.pip
```
### Expected behavior
pip might raise a warning but should probably not completely fail ?

Any known solution to this kind of problem ? :thinking:

---
GitHub: https://github.com/NixOS/nixpkgs/issues/198059
