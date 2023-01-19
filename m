From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qemacs: fix cross-compilation
Date: Thu, 19 Jan 2023 16:00:09 +0000
Message-ID: <209417.c1397209535@nixpkgs.nixlore.dev>
In-Reply-To: <209417@nixpkgs.nixlore.dev>
References: <209417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209417#issuecomment-1397209535
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build on darwin seems broken, is it related?

it's a pre-existing issue, fixed the gcc error but there's still

```
qe.c:32:31: error: argument to 'section' attribute is not valid for this target: mach-o section specifier requires a segment and section separated by a comma
int (*__initcall_first)(void) __init_call = NULL;
                              ^
./qe.h:581:57: note: expanded from macro '__init_call'
#define __init_call     __attribute__ ((unused,__section__ (".initcall.init")))
                                                            ^
qe.c:33:32: error: argument to 'section' attribute is not valid for this target: mach-o section specifier requires a segment and section separated by a comma
void (*__exitcall_first)(void) __exit_call = NULL;
                               ^
./qe.h:582:57: note: expanded from macro '__exit_call'
#define __exit_call     __attribute__ ((unused,__section__ (".exitcall.exit")))
```
