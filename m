From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: 1.4.1 -> 1.4.9 and add Darwin support
Date: Tue, 15 Feb 2022 23:00:53 +0000
Message-ID: <148672.c1040882675@nixpkgs.nixlore.dev>
In-Reply-To: <148672@nixpkgs.nixlore.dev>
References: <148672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148672#issuecomment-1040882675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg shows a test failure:

```
[211/1409] Building CXX object CMakeFiles/tg_owt.dir/src/rtc_base/async_socket.cc.o
=== test/integration/aligned_alloc ===
MALLOC_CONF="dirty_decay_ms:-1,muzzy_decay_ms:-1" /nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash test/test.sh test/integration/aligned_alloc test/integration/allocated test/integration/extent test/integration/malloc test/integration/mallocx test/integration/MALLOCX_ARENA test/integration/overflow test/integration/posix_memalign test/integration/rallocx test/integration/sdallocx test/integration/slab_sizes test/integration/thread_arena test/integration/thread_tcache_enabled test/integration/xallocx test/integration/cpp/basic
test_alignment_errors:test/integration/aligned_alloc.c:24: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 0
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 9
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 17
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 33
=== test/integration/aligned_alloc ===
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 65
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 129
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 257
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 513
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 1025
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 2049
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 4097
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 8193
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 16385
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 32769
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 65537
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 131073
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 262145
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 524289
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 1048577
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 2097153
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 4194305
test_alignment_errors (non-reentrant): fail
test_alignment_errors:test/integration/aligned_alloc.c:24: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 0
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 9
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 17
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 33
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 65
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 129
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 257
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 513
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 1025
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 2049
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 4097
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 8193
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 16385
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 32769
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 65537
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 131073
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 262145
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 524289
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 1048577
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 2097153
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 4194305
test_alignment_errors (libc-reentrant): fail
test_alignment_errors:test/integration/aligned_alloc.c:24: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 0
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 9
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 17
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 33
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 65
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 129
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 257
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 513
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 1025
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 2049
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 4097
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 8193
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 16385
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 32769
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 65537
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 131073
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 262145
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 524289
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 1048577
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 2097153
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 4194305
test_alignment_errors (arena_new-reentrant): fail
test_oom_errors:test/integration/aligned_alloc.c:63: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(9223372036854775808, 9223372036854775808)
test_oom_errors:test/integration/aligned_alloc.c:76: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(4611686018427387904, 13835058055282163713)
test_oom_errors:test/integration/aligned_alloc.c:88: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(&p, 16, 18446744073709551600)
test_oom_errors (non-reentrant): fail
test_oom_errors:test/integration/aligned_alloc.c:63: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(9223372036854775808, 9223372036854775808)
test_oom_errors:test/integration/aligned_alloc.c:76: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(4611686018427387904, 13835058055282163713)
test_oom_errors:test/integration/aligned_alloc.c:88: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(&p, 16, 18446744073709551600)
test_oom_errors (libc-reentrant): fail
test_oom_errors:test/integration/aligned_alloc.c:63: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(9223372036854775808, 9223372036854775808)
test_oom_errors:test/integration/aligned_alloc.c:76: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(4611686018427387904, 13835058055282163713)
test_oom_errors:test/integration/aligned_alloc.c:88: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(&p, 16, 18446744073709551600)
test_oom_errors (arena_new-reentrant): fail
test_alignment_and_size (non-reentrant): pass
test_alignment_and_size (libc-reentrant): pass
test_alignment_and_size (arena_new-reentrant): pass
test_zero_alloc (non-reentrant): pass
test_zero_alloc (libc-reentrant): pass
test_zero_alloc (arena_new-reentrant): pass
--- pass: 6/12, skip: 0/12, fail: 6/12 ---
=== test/integration/allocated ===
test_main_thread (non-reentrant): pass
test_main_thread (libc-reentrant): pass
test_main_thread (arena_new-reentrant): pass
test_alignment_errors:test/integration/aligned_alloc.c:24: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 0
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 9
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 17
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 33
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 65
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 129
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 257
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 513
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 1025
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 2049
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 4097
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 8193
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 16385
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 32769
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 65537
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 131073
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 262145
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 524289
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 1048577
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 2097153
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 4194305
test_alignment_errors (non-reentrant): fail
test_alignment_errors:test/integration/aligned_alloc.c:24: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 0
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 9
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 17
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 33
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 65
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 129
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 257
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 513
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 1025
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 2049
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 4097
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 8193
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 16385
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 32769
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 65537
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 131073
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 262145
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 524289
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 1048577
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 2097153
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 4194305
test_alignment_errors (libc-reentrant): fail
test_alignment_errors:test/integration/aligned_alloc.c:24: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 0
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 9
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 17
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 33
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 65
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 129
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 257
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 513
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 1025
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 2049
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 4097
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 8193
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 16385
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 32769
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 65537
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 131073
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 262145
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 524289
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 1048577
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 2097153
test_alignment_errors:test/integration/aligned_alloc.c:32: Failed assertion: (p != ((void*)0) || get_errno() != 22) == (false) --> true != false: Expected error for invalid alignment 4194305
test_alignment_errors (arena_new-reentrant): fail
test_oom_errors:test/integration/aligned_alloc.c:63: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(9223372036854775808, 9223372036854775808)
test_oom_errors:test/integration/aligned_alloc.c:76: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(4611686018427387904, 13835058055282163713)
test_oom_errors:test/integration/aligned_alloc.c:88: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(&p, 16, 18446744073709551600)
test_oom_errors (non-reentrant): fail
test_oom_errors:test/integration/aligned_alloc.c:63: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(9223372036854775808, 9223372036854775808)
test_oom_errors:test/integration/aligned_alloc.c:76: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(4611686018427387904, 13835058055282163713)
test_oom_errors:test/integration/aligned_alloc.c:88: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(&p, 16, 18446744073709551600)
test_oom_errors (libc-reentrant): fail
test_oom_errors:test/integration/aligned_alloc.c:63: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(9223372036854775808, 9223372036854775808)
test_oom_errors:test/integration/aligned_alloc.c:76: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(4611686018427387904, 13835058055282163713)
test_oom_errors:test/integration/aligned_alloc.c:88: Failed assertion: (p != ((void*)0) || get_errno() != 12) == (false) --> true != false: Expected error for aligned_alloc(&p, 16, 18446744073709551600)
test_oom_errors (arena_new-reentrant): fail
test_subthread (non-reentrant): pass
test_alignment_and_size (non-reentrant): pass
test_alignment_and_size (libc-reentrant): pass
```
