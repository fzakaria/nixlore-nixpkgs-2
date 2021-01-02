From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solanum: init at unstable-2020-12-14
Date: Sat, 02 Jan 2021 21:27:12 +0000
Message-ID: <108164.c753531813@nixpkgs.nixlore.dev>
In-Reply-To: <108164@nixpkgs.nixlore.dev>
References: <108164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108164#issuecomment-753531813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

failing tests on darwin:

```
rm -rf runtime/modules && mkdir -p runtime/modules/autoload
for f in ../modules/core/.libs/*.so; do ln -s "../../../modules/core/.libs/${f##*/}" "runtime/modules/${f##*/}"; done
for f in ../modules/.libs/*.so; do ln -s "../../../../modules/.libs/${f##*/}" "runtime/modules/autoload/${f##*/}"; done
ASAN_OPTIONS=":detect_leaks=false" ./runtests -l /private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tests/TESTS

Running all tests listed in TESTS.  If any tests fail, run the failing
test program with runtests -o to see more details.

chmode1.........................ok
match1..........................ok
msgbuf_parse1...................ok
msgbuf_unparse1.................FAILED 343, 349, 351, 355
hostmask1.......................ok
rb_dictionary1..................ok
rb_snprintf_append1.............ok
rb_snprintf_try_append1.........ok
sasl_abort1.....................ok
send1...........................FAILED 21, 24, 81, 84, 87, 90, 93, 96, 99, 102, 141, 144, 150, 153, 177, 180, 186, 189, 452, 455, 470, 473, 487, 490, 504, 507, 946, 949, 958, 961, 1091, 1094, 1101, 1104, 1230, 1233, 1249, 1262, 1265, 1276, 1279, 1305, 1315, 1327, 1337, 1500, 1513, 1526, 1529, 1555, 1567, 1580, 1591, 1602, 1605, 1616, 1629, 1640, 1643, 1780, 1793, 1806, 1809, 1835, 1849, 1864, 1877, 1888, 1891, 2036, 2039, 2055, 2070, 2073, 2099, 2113, 2124, 2127, 2138, 2141, 2152, 2155, 2271, 2285, 2299, 2302, 2330, 2340, 2350, 2368, 2505, 2520, 2770, 2773, 2812, 2815, 2850, 2853, 2892, 2895, 3090, 3093, 3132, 3135, 3170, 3173, 3212, 3215, 3508, 3532, 3545, 3591, 3596, 3667, 3672, 3676, 3681, 3685, 3689, 3693, 3698, 3702, 3707, 3711, 3715, 3992, 4008, 4016, 4032, 4038, 4058, 4068, 4088, 4096, 4116, 4126, 4146, 4154, 4176, 4187, 4209, 4310, 4326, 4333, 4349, 4357, 4373, 4380, 4396, 4443, 4446, 4456, 4459, 4470, 4517, 4520, 4530, 4533, 4544
send_multiline1.................ok
serv_connect1...................FAILED 5, 8, 12
substitution1...................ok

Failed Set                 Fail/Total (%) Skip Stat  Failing Tests
-------------------------- -------------- ---- ----  ------------------------
msgbuf_unparse1               4/355    1%    0    0  343, 349, 351, 355
send1                       159/4636   3%    0    0  21, 24, 81, 84, 87, ...
serv_connect1                 3/16    19%    0    0  5, 8, 12

Failed 166/7004 tests, 97.63% okay.
Files=13,  Tests=7004,  3.39 seconds (0.40 usr + 1.69 sys = 2.09 CPU)
make[3]: *** [Makefile:934: check-local] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tests'
make[2]: *** [Makefile:757: check-am] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source/tests'
make[1]: *** [Makefile:475: check-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-solanum-unstable-2020-12-14.drv-0/source'
make: *** [Makefile:773: check] Error 2
```
