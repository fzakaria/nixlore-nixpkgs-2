From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: Fix compilation w/ newer glib/gcc
Date: Mon, 13 Mar 2023 06:39:02 +0000
Message-ID: <220751.c1465590646@nixpkgs.nixlore.dev>
In-Reply-To: <220751@nixpkgs.nixlore.dev>
References: <220751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220751#issuecomment-1465590646
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix building with both gcc 13 and glib 2.76, a quick search shows me these patches:

- https://github.com/Gnucash/gnucash/commit/ce3447e6ea8b2f734b24a2502e865ebbbc21aaaa
- https://github.com/Gnucash/gnucash/commit/184669f517744ac7be6e420e5e1f359384f676d5
- https://github.com/Gnucash/gnucash/commit/abcce5000ca72bf943ca8951867729942388848e
- https://github.com/Gnucash/gnucash/commit/89e63ef67235d231d242f018894295a6cb38cfc3

([What does `bis` and `ter` in the commit message mean?](https://stackoverflow.com/a/69235198))

For some reason after fetching these patches this still doesn't build for me as the [`test_xaccFreeAccount`](https://github.com/Gnucash/gnucash/blob/7a4a959a9e316fe03431c9ea2333cf437ce74baa/libgnucash/engine/test/utest-Account.cpp#L859) test fails :confused: But I am testing this against 52ada08dc8f91afdd4fb44d530643cb211301e89 (i.e. glib 2.75.4) since there is no webkitgtk cache on current gnome branch this may or may not be a false positive, I may re-try later™

Not-so-useful build logs
```
 50/115 Test  #34: test-engine ......................Bus error***Exception:   0.18 sec
TAP version 13
# random seed: R02Sd803b1dfd432d4c55cf437d33e3baab9
1..179
# Start of engine tests
# Start of Account tests
ok 1 /engine/Account/gnc set account separator
ok 2 /engine/Account/gnc account name violations errmsg
ok 3 /engine/Account/gnc account list name violations
ok 4 /engine/Account/account create and destroy
ok 5 /engine/Account/xaccMallocAccount
ok 6 /engine/Account/gnc account create root
ok 7 /engine/Account/xaccCloneAccount
ok 8 /engine/Account/xaccFreeAccountChildren

        Start  58: test-qofquerycore
 51/115 Test  #53: test-qofsession ..................   Passed    0.02 sec
```
Not-so-useful backtrace since debug symbols are not installed
```
#0  0x00007fcdbc28aef0 in xaccFreeAccount(account_s*) () from /home/bobby285271/nixpkgs/gnucash-4.12/build/lib/libgnc-engine.so
#1  0x00000000004195e0 in test_xaccFreeAccount(Fixture*, void const*) ()
#2  0x00007fcdbbcdf48e in g_test_run_suite_internal () from /nix/store/anmfhp3l4grqqpq7zlh0hpvvby06c1sz-glib-2.75.4/lib/libglib-2.0.so.0
#3  0x00007fcdbbcdf0d5 in g_test_run_suite_internal () from /nix/store/anmfhp3l4grqqpq7zlh0hpvvby06c1sz-glib-2.75.4/lib/libglib-2.0.so.0
#4  0x00007fcdbbcdf0d5 in g_test_run_suite_internal () from /nix/store/anmfhp3l4grqqpq7zlh0hpvvby06c1sz-glib-2.75.4/lib/libglib-2.0.so.0
#5  0x00007fcdbbcdf9e2 in g_test_run_suite () from /nix/store/anmfhp3l4grqqpq7zlh0hpvvby06c1sz-glib-2.75.4/lib/libglib-2.0.so.0
#6  0x00007fcdbbcdfa4d in g_test_run () from /nix/store/anmfhp3l4grqqpq7zlh0hpvvby06c1sz-glib-2.75.4/lib/libglib-2.0.so.0
#7  0x000000000040e4ef in main ()
```
