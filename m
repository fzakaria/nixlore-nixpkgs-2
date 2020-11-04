From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: add missing ethtool and notmuch buildInputs
Date: Wed, 04 Nov 2020 15:43:24 +0000
Message-ID: <102679.c721808603@nixpkgs.nixlore.dev>
In-Reply-To: <102679@nixpkgs.nixlore.dev>
References: <102679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102679#issuecomment-721808603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102679` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- i3status-rust
```
   PASS   Show message: json --body=false                                                                                      PASS   Search message: json                                                                                                 PASS   Show message: json, utf-8                                                                                           FATAL: /build/notmuch/test/T160-json.sh: interrupted by signal 15                                                                                                                                                                                       Notmuch test suite complete.
  311/317 tests passed.
  6 tests failed.
  ERROR: Aborting on T160-json (returned 124)
  make: *** [test/Makefile.local:75: test] Error 1
cannot build derivation '/nix/store/b4vbvkd48wbl0nis8mi0lbm5a0l1qm1j-i3status-rust-0.14.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xdad5vh44f8xz9n0kgf3658w4cqk6xw2-env.drv': 1 dependencies couldn't be built
```
Sadly it failed to pull the entire error log.

edit:

notmuch fails to build with test errros:
```
FAIL   Show, default exclusion
        --- T140-excludes.41.expected   2020-11-04 15:44:46.015292690 +0000
        +++ T140-excludes.41.output     2020-11-04 15:44:46.015292690 +0000
        @@ -1,4 +1 @@
        -
         message{ id:XXXXX depth:0 match:1 excluded:0 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: reply 4
        -
         message{ id:XXXXX depth:0 match:1 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 3
        +
/build/notmuch/test/T140-excludes.sh: /nix/store/8kv1647yhqd13z571h56rgm2ldm567dm-gnugrep-3.5/bin/egrep: /bin/sh: bad interpreter: No such file or directory
sed: couldn't flush stdout: Broken pipe
```
```
 FAIL   Show, default exclusion (entire-thread)                                                                                     --- T140-excludes.42.expected   2020-11-04 15:44:46.027292766 +0000                                                         +++ T140-excludes.42.output     2020-11-04 15:44:46.027292766 +0000                                                         @@ -1,24 +1 @@                                                                                                              -                                                                                                                            message{ id:XXXXX depth:0 match:0 excluded:0 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: top message
        -
         message{ id:XXXXX depth:1 match:0 excluded:0 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: reply 1
        -
         message{ id:XXXXX depth:2 match:0 excluded:1 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: reply 2
        -
         message{ id:XXXXX depth:3 match:0 excluded:0 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: reply 3
        -
         message{ id:XXXXX depth:4 match:1 excluded:0 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: reply 4
        -
         message{ id:XXXXX depth:5 match:0 excluded:0 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: reply 5
        -
         message{ id:XXXXX depth:0 match:0 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: top message
        -
         message{ id:XXXXX depth:1 match:0 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 1
        -
         message{ id:XXXXX depth:2 match:0 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 2
        -
         message{ id:XXXXX depth:3 match:1 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 3
        -
         message{ id:XXXXX depth:4 match:0 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 4
        -
         message{ id:XXXXX depth:5 match:0 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 5
        -Subject: No messages excluded: single match: reply 5                                                    [200/30154]        +
/build/notmuch/test/T140-excludes.sh: /nix/store/8kv1647yhqd13z571h56rgm2ldm567dm-gnugrep-3.5/bin/egrep: /bin/sh: bad interpreter: No such file or directory
sed: couldn't write 52 items to stdout: Broken pipe
 FAIL   Show, exclude=true
        --- T140-excludes.43.expected   2020-11-04 15:44:46.039292841 +0000
        +++ T140-excludes.43.output     2020-11-04 15:44:46.039292841 +0000
        @@ -1,4 +1 @@
        -
         message{ id:XXXXX depth:0 match:1 excluded:0 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: reply 4
        -
         message{ id:XXXXX depth:0 match:1 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 3
        +
/build/notmuch/test/T140-excludes.sh: /nix/store/8kv1647yhqd13z571h56rgm2ldm567dm-gnugrep-3.5/bin/egrep: /bin/sh: bad interpreter: No such file or directory
sed: couldn't flush stdout: Broken pipe
 FAIL   Show, exclude=true (entire-thread)
        --- T140-excludes.44.expected   2020-11-04 15:44:46.051292916 +0000
        +++ T140-excludes.44.output     2020-11-04 15:44:46.051292916 +0000
        @@ -1,24 +1 @@
        -
         message{ id:XXXXX depth:0 match:0 excluded:0 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: top message
        -
         message{ id:XXXXX depth:1 match:0 excluded:0 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: reply 1
        -
         message{ id:XXXXX depth:2 match:0 excluded:1 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: reply 2
        -
         message{ id:XXXXX depth:3 match:0 excluded:0 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: reply 3
        -
         message{ id:XXXXX depth:4 match:1 excluded:0 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: reply 4
        -
         message{ id:XXXXX depth:5 match:0 excluded:0 filename:XXXXX
        -Subject: Some messages excluded: single non-excluded match: reply 5
        -
         message{ id:XXXXX depth:0 match:0 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: top message
        -
         message{ id:XXXXX depth:1 match:0 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 1
        -
         message{ id:XXXXX depth:2 match:0 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 2
        -
         message{ id:XXXXX depth:3 match:1 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 3
        -
         message{ id:XXXXX depth:4 match:0 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 4
        -
         message{ id:XXXXX depth:5 match:0 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 5
        +
/build/notmuch/test/T140-excludes.sh: /nix/store/8kv1647yhqd13z571h56rgm2ldm567dm-gnugrep-3.5/bin/egrep: /bin/sh: bad interpreter: No such file or directory
sed: couldn't write 52 items to stdout: Broken pipe
 FAIL   Show, exclude=false
        --- T140-excludes.45.expected   2020-11-04 15:44:46.063292991 +0000
        +++ T140-excludes.45.output     2020-11-04 15:44:46.063292991 +0000
        @@ -1,12 +1 @@
        -
         message{ id:XXXXX depth:0 match:1 excluded:1 filename:XXXXX
        -Subject: All messages excluded: single match: reply 2
        -
         message{ id:XXXXX depth:0 match:1 excluded:1 filename:XXXXX
        -Subject: All messages excluded: double match: reply 2
        -
         message{ id:XXXXX depth:1 match:1 excluded:1 filename:XXXXX
        -Subject: All messages excluded: double match: reply 4
        -
         message{ id:XXXXX depth:0 match:1 excluded:1 filename:XXXXX
        -Subject: Some messages excluded: single excluded match: reply 3
         message{ id:XXXXX depth:0 match:1 excluded:0 filename:XXXXX                                             [120/30154]        -Subject: Some messages excluded: single non-excluded match: reply 4
        -
         message{ id:XXXXX depth:0 match:1 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 3
        +
/build/notmuch/test/T140-excludes.sh: /nix/store/8kv1647yhqd13z571h56rgm2ldm567dm-gnugrep-3.5/bin/egrep: /bin/sh: bad interpreter: No such file or directory
sed: couldn't flush stdout: Broken pipe
 FAIL   Show, exclude=false (entire-thread)
        --- T140-excludes.46.expected   2020-11-04 15:44:46.075293065 +0000
        +++ T140-excludes.46.output     2020-11-04 15:44:46.075293065 +0000
        @@ -1,60 +1 @@
        -
         message{ id:XXXXX depth:0 match:0 excluded:1 filename:XXXXX
        -Subject: All messages excluded: single match: top message
        -
         message{ id:XXXXX depth:1 match:0 excluded:1 filename:XXXXX
        -Subject: All messages excluded: single match: reply 1
        -
         message{ id:XXXXX depth:2 match:1 excluded:1 filename:XXXXX
        -Subject: All messages excluded: single match: reply 2
        -
         message{ id:XXXXX depth:3 match:0 excluded:1 filename:XXXXX
        -Subject: All messages excluded: single match: reply 3
        -
         message{ id:XXXXX depth:4 match:0 excluded:1 filename:XXXXX
        -Subject: All messages excluded: single match: reply 4
        -
         message{ id:XXXXX depth:5 match:0 excluded:1 filename:XXXXX
        -Subject: All messages excluded: single match: reply 5
        -
         message{ id:XXXXX depth:0 match:0 excluded:1 filename:XXXXX
        -Subject: All messages excluded: double match: top message
        -
         message{ id:XXXXX depth:1 match:0 excluded:1 filename:XXXXX
        -Subject: All messages excluded: double match: reply 1
        -
         message{ id:XXXXX depth:2 match:1 excluded:1 filename:XXXXX
        -Subject: All messages excluded: double match: reply 2
...
         message{ id:XXXXX depth:3 match:1 excluded:0 filename:XXXXX                                              [25/30154]        -Subject: No messages excluded: single match: reply 3
        -
         message{ id:XXXXX depth:4 match:0 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 4
        -
         message{ id:XXXXX depth:5 match:0 excluded:0 filename:XXXXX
        -Subject: No messages excluded: single match: reply 5
        +
/build/notmuch/test/T140-excludes.sh: /nix/store/8kv1647yhqd13z571h56rgm2ldm567dm-gnugrep-3.5/bin/egrep: /bin/sh: bad interpreter: No such file or directory
sed: couldn't write 53 items to stdout: Broken pipe
sed: couldn't write 80 items to stdout: Broken pipe

```
