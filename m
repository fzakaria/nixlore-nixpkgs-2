From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] boehmgc: 8.0.6 -> 8.2.0
Date: Sun, 26 Dec 2021 09:05:48 +0000
Message-ID: <150236.c1001133716@nixpkgs.nixlore.dev>
In-Reply-To: <150236@nixpkgs.nixlore.dev>
References: <150236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150236#issuecomment-1001133716
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

8.2.0 also misses a header in includes (9f3f822984a3ec939de6dd0f4f632e486d451ad6) and breaks guile-3 builds:

```
error: builder for '/nix/store/v3vkr9vaxg278mdi6cv2a0jaqw8mn3xp-guile-3.0.7.drv' failed with exit code 2;
       last 10 log lines:
       >                  from alist.c:31:
       > /nix/store/2dzi3ls093ffivpp6ykhb3wh33ngyaww-boehm-gc-8.2.0-dev/include/gc/gc.h:1784:11: fatal error: gc_pthread_redirects.h: No such file or directory
       >  1784 | # include "gc_pthread_redirects.h"
       >       |           ^~~~~~~~~~~~~~~~~~~~~~~~
```

I suggest a revert for now.
