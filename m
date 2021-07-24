From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: fix 1.5.0 tests on darwin
Date: Sat, 24 Jul 2021 02:51:18 +0000
Message-ID: <131289.c885990041@nixpkgs.nixlore.dev>
In-Reply-To: <131289@nixpkgs.nixlore.dev>
References: <131289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131289#issuecomment-885990041
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rb2k I don't understand how your fix works. It appears to only avoid removing cases for FreeBSD/NetBSD/OpenBSD, which should not be relevant to macOS. Your change is basically no-op.

> are you cross compiling somehow? (Disables the tests)

```
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
patching script interpreter paths in ../programs/zstdgrep
../programs/zstdgrep: interpreter directive changed from "#!/bin/sh" to "/nix/store/07qavfgpmj0rg4hcp84zyh13cq834ysi-bash-4.4-p23/bin/sh"
Test project /tmp/nix-build-zstd-1.5.0.drv-0/source/build_
    Start 4: playTests
1/1 Test #4: playTests ........................   Passed   18.75 sec

100% tests passed, 0 tests failed out of 1

Label Time Summary:
Medium    =  18.75 sec*proc (1 test)

Total Test time (real) =  18.76 sec
```
