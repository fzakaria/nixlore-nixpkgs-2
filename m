From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nbval: disable failing tests
Date: Tue, 09 Nov 2021 23:27:11 +0000
Message-ID: <145267.c964636587@nixpkgs.nixlore.dev>
In-Reply-To: <145267@nixpkgs.nixlore.dev>
References: <145267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145267#issuecomment-964636587
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This brings us to the broken `ipydatawidgets` package (https://hydra.nixos.org/build/157300912).
```bash
[...]
builder for '/nix/store/5d14zfiwd4v1qs6xlfkpbqjiljzd04a1-python3.8-ipydatawidgets-4.2.0.drv' failed with exit code 1; last 10 log lines:
  configuring
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 35, in <module>
      from jupyter_packaging import (create_cmdclass, install_npm, ensure_targets,
  ModuleNotFoundError: No module named 'jupyter_packaging'
builder for '/nix/store/m1qdqhxnc0a0jac4wmpjah6a9xi61a08-python3.9-ipydatawidgets-4.2.0.drv' failed with exit code 1; last 10 log lines:
  configuring
  no configure script, doing nothing
  building
  Executing setuptoolsBuildPhase
  Traceback (most recent call last):
    File "/build/ipydatawidgets-4.2.0/nix_run_setup", line 8, in <module>
      exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
    File "setup.py", line 35, in <module>
      from jupyter_packaging import (create_cmdclass, install_npm, ensure_targets,
  ModuleNotFoundError: No module named 'jupyter_packaging'
cannot build derivation '/nix/store/p3d3fmhbsv9x0ffxx9k1nsar0wdmxksi-review-shell.drv': 2 dependencies couldn't be built
```
