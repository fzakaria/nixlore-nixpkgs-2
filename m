From: "sbourdeauducq" <sbourdeauducq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How are we supposed to use clang-unwrapped multi-output?
Date: Thu, 24 Jun 2021 13:27:41 +0000
Message-ID: <128016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128016
X-GitHub-Login: sbourdeauducq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clang uses the path to the ``clang`` executable in order to find the system include files. In nixpkgs 21.05, those include files have been moved into a separate ``lib`` output.

Unfortunately, Clang uses the final executable path (i.e. after symlinks are resolved) to look for include files. This means that:
* ``(pkgs.buildEnv { name = "clang"; paths = [ pkgs.llvmPackages_9.clang-unwrapped pkgs.llvmPackages_9.clang-unwrapped.lib ]; })``
* ``(pkgs.symlinkJoin { name = "clang"; paths = [ pkgs.llvmPackages_9.clang-unwrapped pkgs.llvmPackages_9.clang-unwrapped.lib ]; })``
both result in compilers that are unable to find the include files.

The only way I could get it to work is with:
```
pkgs.runCommand "clang" {} "mkdir $out; cp -r ${pkgs.llvmPackages_9.clang-unwrapped}/* ${pkgs.llvmPackages_9.clang-unwrapped.lib}/* $out";
```
...with an obvious disadvantage in terms of disk space usage.

Is there a better option? Was it a good idea to split the ``lib`` output considering this problem?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/128016
