From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] palemoon: 31.2.0.1 -> 31.3.0.1
Date: Sun, 02 Oct 2022 22:16:44 +0000
Message-ID: <194003.c1264745043@nixpkgs.nixlore.dev>
In-Reply-To: <194003@nixpkgs.nixlore.dev>
References: <194003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194003#issuecomment-1264745043
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the [same problem as always](https://forum.palemoon.org/viewtopic.php?f=5&t=28480). :confused:
```
78 0:34.37(B Traceback (most recent call last):
78 0:34.37(B   File "/build/source/platform/config/pythonpath.py", line 56, in <module>
78 0:34.37(B     main(sys.argv[1:])
78 0:34.37(B   File "/build/source/platform/config/pythonpath.py", line 48, in main
78 0:34.37(B     execfile(script, frozenglobals)
78 0:34.37(B   File "/build/source/platform/python/mozbuild/mozbuild/action/xpidl-process.py", line 20, in <module>
78 0:34.37(B     from xpidl.typelib import write_typelib
78 0:34.37(B EOFError: EOF read where object expected
78 0:34.37(B make[6]: *** [Makefile:45: ../../../dist/bin/browser/components/shellservice.xpt] Error 1
```
> Try powering through a little less excessively […] so python configure has a chance to write out the temporary configuration files before they are being used.

> Another potential issue is the related I/O when doing many parallel tasks, especially early in the build process where many files are being read and written by the build system. if you want to run many parallel tasks you must have very fast I/O as well.
