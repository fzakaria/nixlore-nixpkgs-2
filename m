From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeflate: 1.6 -> 1.7
Date: Tue, 24 Nov 2020 20:14:35 +0000
Message-ID: <103449.c733209033@nixpkgs.nixlore.dev>
In-Reply-To: <103449@nixpkgs.nixlore.dev>
References: <103449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103449#issuecomment-733209033
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 103449` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python27Packages.HTSeq

  1 package failed to build:

- lumpy

  11 packages built:

- deeptools
- libdeflate
- python27Packages.pysam
- python37Packages.HTSeq
- python37Packages.cnvkit
- python37Packages.pysam
- python38Packages.HTSeq
- python38Packages.cnvkit
- python38Packages.pysam
- tebreak
- truvari

dmd fails before and after this which is a dependency of lumpy:
```
Test runnable/gdb1.d failed.  The logged output:
/build/dmd/generated/linux/release/64/dmd -conf= -m64 -Irunnable -g -fPIC  -odtest_results/runnable -oftest_results/runnable/gdb1_0  runnable/gdb1.d
gdb test_results/runnable/gdb1_0 --batch -x test_results/runnable/gdb1_0.gdb
Breakpoint 1 at 0x401147: file ../../druntime/import/core/internal/entrypoint.d, line 29.
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/a6rnjp15qgp8a699dlffqj94hzy1nldg-glibc-2.32/lib/libthread_db.so.1".

Breakpoint 1, main (argc=3, argv=0x7fffffffbcf8) at ../../druntime/import/core/internal/entrypoint.d:29
29                  return _d_run_main(argc, argv, &_Dmain);
RESULT=test_results/runnable/gdb1_0.gdb:5: Error in sourced command file:
No symbol "args" in current context.


==============================
Test runnable/gdb1.d failed: expected rc == 0, exited with rc == 1

make[1]: *** [Makefile:156: test_results/runnable/gdb1.d.out] Error 1
make[1]: *** Waiting for unfinished jobs....
 ... runnable/foreach.d             -fPIC (-inline -release -g -O)
 ... runnable/foreach2.d            -fPIC (-inline -release -g -O)
 ... runnable/foreach3.d            -fPIC (-inline -release -g -O)
 ... runnable/foreach5.d            -fPIC (-inline -release -g -O)
 ... runnable/funclit.d             -fPIC (-inline -release -g -O)
 ... runnable/functype.d            -fPIC (-inline -release -g -O)
 ... runnable/foreach4.d            -fPIC (-inline -release -g -O)
make: *** [Makefile:188: start_runnable_tests] Error 2
make: Leaving directory '/build/dmd/test'
builder for '/nix/store/yd9ala0sf8djwv637yn3ac3b9wxnv373-dmd-2.091.1.drv' failed with exit code 2
error: build of '/nix/store/yd9ala0sf8djwv637yn3ac3b9wxnv373-dmd-2.091.1.drv' failed
```
