From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have IOSurface depend on Libsystem rather than XPC
Date: Fri, 22 Apr 2022 21:17:12 +0000
Message-ID: <163052.c1106872772@nixpkgs.nixlore.dev>
In-Reply-To: <163052@nixpkgs.nixlore.dev>
References: <163052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163052#issuecomment-1106872772
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In theory, including libc++'s `math.h` before libSystem's `math.h` should be safe, because libc++'s is compatible:
```
#include_next <math.h>

// redefines some macros from math.h as functions
```
However, I would be more surprised if something doesn't break after making this change either.

I am trying to dig into this more today, but my lack of experience with debugging and developing in nixpkgs is showing. My plan is to connect to the Matrix channel and ask for some advice there.
