From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] palemoon: 29.4.0.2 -> 29.4.1
Date: Sat, 18 Sep 2021 16:32:02 +0000
Message-ID: <138356.c922336466@nixpkgs.nixlore.dev>
In-Reply-To: <138356@nixpkgs.nixlore.dev>
References: <138356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138356#issuecomment-922336466
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[…]Traceback (most recent call last):
78 0:56.57(B   File "/build/source/platform/config/pythonpath.py", line 56, in <module>
78 0:56.57(B     main(sys.argv[1:])
78 0:56.57(B   File "/build/source/platform/config/pythonpath.py", line 48, in main
78 0:56.57(B     execfile(script, frozenglobals)
78 0:56.57(B   File "/build/source/platform/python/mozbuild/mozbuild/action/xpidl-process.py", line 20, in <module>
78 0:56.57(B     from xpidl.typelib import write_typelib
78 0:56.57(B   File "/build/source/platform/xpcom/idl-parser/xpidl/typelib.py", line 13, in <module>
78 0:56.57(B     import xpt
78 0:56.57(B EOFError: EOF read where object expected
78 0:56.57(B
78 0:56.57(B make[6]: *** [Makefile:44: ../../../dist/bin/components/dom_bindings.xpt] Error 1
```
Same error as [last time](https://github.com/NixOS/nixpkgs/pull/134844#issuecomment-902983712). I usually build PM with 24 - 36 threads and have never had this issue, but maybe going that high (ofborg goes even higher) leads to inconsistencies with the build system?

I'll run a nixpkgs-review.
