From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Tue, 09 Nov 2021 01:37:39 +0000
Message-ID: <124556.c963733630@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-963733630
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In terms of memory safety - as an alternative to [CodeHawk-C](https://github.com/static-analysis-engineering/CodeHawk-C), we could also consider using [`infer` by Facebook](https://fbinfer.com/). *(Downside: not as lightweight)*

Here is an example to demonstrate null pointer dereferencing and buffer overrun issues:
```c
#include <unistd.h>
#include <stdlib.h>
#include <string.h>

int main(int argc, char **argv) {
    char **argv_tmp = malloc(sizeof(*argv_tmp) * (4 + argc));
    argv_tmp[0] = argv[0];
    argv_tmp[1] = "-x";
    argv_tmp[2] = "-y";
    argv_tmp[3] = "-z";
    for (int i = 1; i < argc; ++i) {
        argv_tmp[5 + i] = argv[i];
    }
    argv_tmp[4 + argc] = NULL;
    argv = argv_tmp;

    argv[0] = "my-wrapper";
    return execv("/path/to/executable", argv);
}
```
Command:
`infer run` [`--biabduction`](https://fbinfer.com/docs/checker-biabduction) [`--bufferoverrun`](https://fbinfer.com/docs/checker-bufferoverrun) `--` `gcc -c main.c`
```c
Capturing in make/cc mode...
Found 1 source file to analyze in /home/tobias/infer-test/infer-out
1/1 [################################################################################] 100% 167ms

main.c:14: error: Buffer Overrun L1
  Offset: `argc` + 4 Size: `argc` + 4.
  12.         argv_tmp[5 + i] = argv[i];
  13.     }
  14.     argv_tmp[4 + argc] = NULL;
          ^
  15.     argv = argv_tmp;
  16. 

main.c:12: error: Buffer Overrun L2
  Offset: [6, `argc` + 4] Size: `argc` + 4.
  10.     argv_tmp[3] = "-z";
  11.     for (int i = 1; i < argc; ++i) {
  12.         argv_tmp[5 + i] = argv[i];
              ^
  13.     }
  14.     argv_tmp[4 + argc] = NULL;

main.c:7: error: Null Dereference
  pointer `argv_tmp` last assigned on line 6 could be null and is dereferenced at line 7, column 5.
  5. int main(int argc, char **argv) {
  6.     char **argv_tmp = malloc(sizeof(*argv_tmp) * (4 + argc));
  7.     argv_tmp[0] = argv[0];
         ^
  8.     argv_tmp[1] = "-x";
  9.     argv_tmp[2] = "-y";


Found 3 issues
            Issue Type(ISSUED_TYPE_ID): #
    Null Dereference(NULL_DEREFERENCE): 1
  Buffer Overrun L2(BUFFER_OVERRUN_L2): 1
  Buffer Overrun L1(BUFFER_OVERRUN_L1): 1
```
In order to fix these issues, I can then do:
```c
#include <unistd.h>
#include <stdlib.h>
#include <string.h>
#include <assert.h>

int main(int argc, char **argv) {
    char **argv_tmp = malloc(sizeof(*argv_tmp) * (4 + argc));
    assert(argv_tmp != NULL);
    argv_tmp[0] = argv[0];
    argv_tmp[1] = "-x";
    argv_tmp[2] = "-y";
    argv_tmp[3] = "-z";
    for (int i = 1; i < argc; ++i) {
        argv_tmp[3 + i] = argv[i];
    }
    argv_tmp[3 + argc] = NULL;
    argv = argv_tmp;

    argv[0] = "my-wrapper";
    return execv("/path/to/executable", argv);
}
```
```c
Capturing in make/cc mode...
Found 1 source file to analyze in /home/tobias/infer-test/infer-out
1/1 [################################################################################] 100% 227ms

  No issues found  
```
### A relevant takeaway:

Infer static analysis wants us to check that the returned value from malloc is not a NULL pointer. If malloc fails, we probably want to crash anyways - so we can use assert to be explicit about this behaviour. If malloc actually fails - then we will also get much better error messages when using assert:
```
[1]    1020278 segmentation fault (core dumped)  ./a.out
```
vs
```
a.out: main.c:8: main: Assertion `argv_tmp != NULL' failed.
[1]    1020411 abort (core dumped)  ./a.out
```
