From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compilation support for systemd broken
Date: Mon, 01 Mar 2021 03:34:07 +0000
Message-ID: <114687.c787612126@nixpkgs.nixlore.dev>
In-Reply-To: <114687@nixpkgs.nixlore.dev>
References: <114687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114687#issuecomment-787612126
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without actively looking, I'll give a guesstimate of what I think happens.

```
  OSError: [Errno 8] Exec format error: '/build/source/tools/xml_helper.py'
```

This is likely because the build tries to execute *something* for the wrong platform. It might be that the shell wrapper for *something* was made with the wrong makeWrapper. E.g. the makeWrapper for the target, and not the host. It might be that *something* needs both makeWrappers to exist.

This might be *further* muddied by the fact that libc `exec` will *fall back to /bin/sh if the interpreter is not executable*.

> If the header of a file isn't recognized (the attempted execve(2) failed with the error ENOEXEC), these functions will execute the shell (/bin/sh) with the path of the file as its first argument. (If this attempt fails, no further searching is done.)

— https://man7.org/linux/man-pages/man3/exec.3.html

It was known that things in cross-compiled NixOS systems used the wrong `runtimeShell` on the target. But it wasn't an issue, in the end, by sheer coincidence and luck that libc has this dangerous fallback behaviour.

* * *

That treewide change probably shouldn't have been merged without a much much much in-depth test. It is showing that things might have been working by luck, but they were working. Furthermore, the way the treewide change was authored (one giga-commit) makes it extremely hard to bisect *which* changes are causing issues :/. This wasn't a trivial treewide change I think. Even though it may have looked like one on the surface.
