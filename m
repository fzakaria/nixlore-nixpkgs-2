From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib.modules: support strings with absolute paths in `disabledModules`
Date: Thu, 25 Aug 2022 12:34:32 +0000
Message-ID: <188289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188289
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Copy of commit message
This is particularly useful for disabling modules defined in a flake.
Example:
```nix
disabledModules = [ "${flake}/modules/mymodule.nix" ];
```
Previously, absolute string paths were internally prepended with `modulesPath`, which caused the module filtering to fail.


#### Discussion

A workaround for disabling a flake module is to convert the string to a path, which
requires discarding the string context:
```nix
disabledModules = [ (/. + (builtins.unsafeDiscardStringContext "${flake}/modules/mymodule.nix")) ];
```

Here is [a flake](https://github.com/erikarvstedt/flake-disable-modules/) which demos this fix:
```bash
nix eval --no-write-lock-file github:erikarvstedt/flake-disable-modules#before
# error: module2.nix was included
nix eval --no-write-lock-file github:erikarvstedt/flake-disable-modules#after
# Success
```
Note: `--no-write-lock-file` is required due to https://github.com/NixOS/nix/issues/6352

---
GitHub: https://github.com/NixOS/nixpkgs/pull/188289
base-commit: 98ef945bc34fd083f49e6633ecda01365b8a5001
