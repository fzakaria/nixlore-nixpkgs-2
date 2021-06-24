From: "wchresta" <wchresta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Thu, 24 Jun 2021 17:12:49 +0000
Message-ID: <127948.c867811503@nixpkgs.nixlore.dev>
In-Reply-To: <127948@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#issuecomment-867811503
X-GitHub-Login: wchresta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on NixOS, seems fine.


One thing that caught my eye is that the created output program when compiling an idris2 application contains the Darwin-check, too:

```
$ idris2 hello.idr -o hello
$ vi ./build/exec/hello
```
```
#!/bin/sh

set -e # exit on any error

if [ "$(uname)" = Darwin ]; then
  DIR=$(zsh -c 'printf %s "$0:A:h"' "$0")
else
  DIR=$(dirname "$(readlink -f -- "$0")")
fi
export LD_LIBRARY_PATH="$DIR/hello_app":$LD_LIBRARY_PATH
"$DIR/hello_app/hello.so" "$@"
```

So the check is part of the produced output, and not just the idris2 compiler. I strongly suspect that the proposed fix above will fix the compiler, but will not fix the produced binaries for MacOS (as has been mentioned).

I'm not sure what the correct solution is, here. We can either add zsh as a propagated dependency, which means the binaries would start to fail when you uninstall the idris2 compiler (which is super weird), or we can try to get this fixed upstream (which might be better).
