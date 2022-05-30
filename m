From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readline: default to readline81 instead of readline6
Date: Mon, 30 May 2022 04:24:56 +0000
Message-ID: <151090.c1140681329@nixpkgs.nixlore.dev>
In-Reply-To: <151090@nixpkgs.nixlore.dev>
References: <151090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151090#issuecomment-1140681329
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing crashes in the repl on aarch64-darwin in python3.7, python3.9 and python3.11 when resizing my terminal with backtraces like:
```
Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   libsystem_kernel.dylib        	       0x1bf13ad98 __pthread_kill + 8
1   libsystem_pthread.dylib       	       0x1bf16fee0 pthread_kill + 288
2   libsystem_c.dylib             	       0x1bf0aa340 abort + 168
3   libsystem_malloc.dylib        	       0x1bef8c8c0 malloc_vreport + 552
4   libsystem_malloc.dylib        	       0x1bef8ff34 malloc_report + 64
5   libsystem_malloc.dylib        	       0x1bef7ecf4 free + 300
6   ???                           	       0x10497cd98 call_readline + 720
7   ???                           	       0x104bfba50 PyOS_Readline + 228
8   ???                           	       0x104bfe384 tok_nextc + 268
9   ???                           	       0x104bfc324 tok_get + 160
10  ???                           	       0x104bfc264 _PyTokenizer_Get + 20
11  ???                           	       0x104bd1a88 _PyPegen_fill_token + 68
12  ???                           	       0x104bd695c _PyPegen_parse + 736
13  ???                           	       0x104bd2a68 _PyPegen_run_parser + 20
14  ???                           	       0x104bd2cf0 _PyPegen_run_parser_from_file_pointer + 284
15  ???                           	       0x104d47ffc PyRun_InteractiveOneObjectEx + 428
16  ???                           	       0x104d47628 _PyRun_InteractiveLoopObject + 168
17  ???                           	       0x104d474c4 _PyRun_AnyFileObject + 76
18  ???                           	       0x104d47de8 PyRun_AnyFileExFlags + 68
19  ???                           	       0x104d66f6c Py_RunMain + 2352
20  ???                           	       0x104d67154 pymain_main + 344
21  ???                           	       0x104d671e0 Py_BytesMain + 56
22  dyld                          	       0x10468d08c start + 520
```

Updating readline seems to make this not happen.
