From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aflplusplus: 2.65c -> 2.66c
Date: Tue, 08 Sep 2020 08:19:11 +0000
Message-ID: <94680.c688704350@nixpkgs.nixlore.dev>
In-Reply-To: <94680@nixpkgs.nixlore.dev>
References: <94680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94680#issuecomment-688704350
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So my output is this:

```
[*] Execution cmocka Unit-Tests 
make: Entering directory '/build/source'
./test/unittests/unit_maybe_alloc
[==========] Running 5 test(s).
[ RUN      ] test_null_allocs
[       OK ] test_null_allocs
[ RUN      ] test_nonpow2_size
[       OK ] test_nonpow2_size
[ RUN      ] test_zero_size
)B
[-] PROGRAM ABORT : cannot grow to non-positive size
         Location : ck_maybe_grow(), include/alloc-inl.h:830

Expected assertion 0 occurred
[       OK ] test_zero_size
[ RUN      ] test_unchanged_size
[       OK ] test_unchanged_size
[ RUN      ] test_grow_multiple
[       OK ] test_grow_multiple
[==========] 5 test(s) run.
[  PASSED  ] 5 test(s).
./test/unittests/unit_preallocable
[==========] Running 2 test(s).
[ RUN      ] test_alloc_free
[       OK ] test_alloc_free
[ RUN      ] test_prealloc_overflow
[       OK ] test_prealloc_overflow
[==========] 2 test(s) run.
[  PASSED  ] 2 test(s).
./test/unittests/unit_list
[==========] Running 3 test(s).
[ RUN      ] test_contains
[       OK ] test_contains
[ RUN      ] test_foreach
[       OK ] test_foreach
[ RUN      ] test_long_list
[       OK ] test_long_list
[==========] 3 test(s) run.
[  PASSED  ] 3 test(s).
./test/unittests/unit_rand
[==========] Running 2 test(s).
[ RUN      ] test_rand_0
[       OK ] test_rand_0
[ RUN      ] test_rand_below
[       OK ] test_rand_below
[==========] 2 test(s) run.
[  PASSED  ] 2 test(s).
./test/unittests/unit_hash
[==========] Running 1 test(s).
[ RUN      ] test_hash
[       OK ] test_hash
[==========] 1 test(s) run.
[  PASSED  ] 1 test(s).
make: Leaving directory '/build/source'
[*] all test cases completed.
[-] not all test cases were executed
[+] all tests were successful :-)
```

Does yours say that tests have failed at the end?

Note the **Expected assertion 0 occurred** after the 'PROGRAM ABORT'.
