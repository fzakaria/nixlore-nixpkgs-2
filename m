From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next 2022-02-03
Date: Wed, 09 Feb 2022 15:28:45 +0000
Message-ID: <158080.c1033883652@nixpkgs.nixlore.dev>
In-Reply-To: <158080@nixpkgs.nixlore.dev>
References: <158080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158080#issuecomment-1033883652
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are 2 test failures on `fish` which would affect configs that set it as the default shell:

```
Testing history
Testing history merge
Testing history path detection
Testing history race conditions
Testing history_sample_fish_1_x
Testing history_sample_fish_2_0
Testing bash import
Testing history_sample_corrupt1
Testing builtin_string
Error: Test failed on line 5589: [string match -r \(\?=ab\\K\) ab]: expected return code 0 but got 2
Error: Test failed on line 5589: [string match -r \(\?=ab\\K\)..\(\?=cd\\K\) abcd]: expected return code 0 but got 2
Testing illegal command exit code
/build/fish-3.3.1/build/test/temp
Testing maybe_t
Testing path normalization
Testing wdirname and wbasename
Testing topic monitor
Torture-testing topic monitor
Testing pipes
Testing fd event signaller
Testing timer format
Testing termsize
Testing killring
Encountered 2 errors in low-level tests
make[3]: *** [CMakeFiles/serial_test_low_level.dir/build.make:70: CMakeFiles/serial_test_low_level] Error 1
make[2]: *** [CMakeFiles/Makefile2:849: CMakeFiles/serial_test_low_level.dir/all] Error 2
make[1]: *** [CMakeFiles/Makefile2:963: CMakeFiles/test.dir/rule] Error 2
make: *** [Makefile:572: test] Error 2
error: builder for '/nix/store/rzmkw370drwwzx2l89968m0404bsaz7p-fish-3.3.1.drv' failed with exit code 2
```
