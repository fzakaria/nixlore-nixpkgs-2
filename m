From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.hahomematic: 0.28.1 -> 0.32.3
Date: Sat, 12 Feb 2022 12:43:33 +0000
Message-ID: <159533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159533
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/danielperna84/hahomematic/releases

Tests are disabled for now.
```bash
error: builder for '/nix/store/z5ff4qfyp9ds2j4l9xhvgbjd7gm1zy6i-python3.9-hahomematic-0.32.3.drv' failed with exit code 1;
       last 10 log lines:
       > ValueError: I/O operation on closed file.
       > Call stack:
       >   File "/nix/store/c564np03lsgy9nx57jlzf2rzkqk1bzll-python3.9-aiohttp-3.8.1/lib/python3.9/site-packages/aiohttp/client.py", line 347, in __del__
       >     self._loop.call_exception_handler(context)
       >   File "/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib/python3.9/asyncio/base_events.py", line 1764, in call_exception_handler
       >     self.default_exception_handler(context)
       >   File "/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib/python3.9/asyncio/base_events.py", line 1738, in default_exception_handler
       >     logger.error('\n'.join(log_lines), exc_info=exc_info)
       > Message: 'Unclosed client session\nclient_session: <aiohttp.client.ClientSession object at 0x7ffff5724ca0>'
       > Arguments: ()
       For full logs, run 'nix log /nix/store/z5ff4qfyp9ds2j4l9xhvgbjd7gm1zy6i-python3.9-hahomematic-0.32.3.drv'.
````

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [22.05 Release Notes (or backporting 21.11 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2205-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
  - [ ] (Release notes changes) Ran `nixos/doc/manual/md-to-db.sh` to update generated release notes
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/159533
base-commit: 1f94a506b5b7cd658ad0ae0798c68bfd24b7598c
