From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm: add in a missing check dep
Date: Fri, 10 Mar 2023 10:16:24 +0000
Message-ID: <218865.c1463581741@nixpkgs.nixlore.dev>
In-Reply-To: <218865@nixpkgs.nixlore.dev>
References: <218865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218865#issuecomment-1463581741
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LLVM 6, with psutil:

```
/nix/store/ljasfl681ldyq7rwj0df94avyzib8kmi-python3-3.10.10-env/bin/python /build/llvm/build/./bin/llvm-lit -svj64 --no-progress-bar /build/llvm/build/utils/lit /build/llvm/build/test
llvm-lit: /build/llvm/build/utils/lit/tests/lit.cfg:58: note: Found python psutil module
-- Testing: 23291 tests, 64 threads --

Testing Time: 57.35s
  Expected Passes    : 22432
  Expected Failures  : 140
  Unsupported Tests  : 719
```

LLVM 6, without psutil:

```
/nix/store/grmc7s8xvc6khbgs0g0rkssc883wwncx-python3-3.10.10/bin/python /build/llvm/build/./bin/llvm-lit -svj64 --no-progress-bar /build/llvm/build/utils/lit /build/llvm/build/test
llvm-lit: /build/llvm/build/utils/lit/tests/lit.cfg:61: warning: Could not import psutil. Some tests will be skipped and the --timeout command line argument will not work.
-- Testing: 23291 tests, 64 threads --

Testing Time: 79.47s
  Expected Passes    : 22430
  Expected Failures  : 140
  Unsupported Tests  : 721

1 warning(s) in tests.
```

LLVM 5, with psutil:

```
/nix/store/ljasfl681ldyq7rwj0df94avyzib8kmi-python3-3.10.10-env/bin/python /build/llvm/utils/lit/lit.py -svj64 --no-progress-bar --param llvm_site_config=/build/llvm/build/test/lit.site.cfg --param llvm_unit_site_config=/build/llvm/build/test/Unit/lit.site.cfg /build/llvm/build/test
-- Testing: 21448 tests, 64 threads --

Testing Time: 22.92s
  Expected Passes    : 20627
  Expected Failures  : 131
  Unsupported Tests  : 690
```

LLVM 5, without psutil:

```
/nix/store/grmc7s8xvc6khbgs0g0rkssc883wwncx-python3-3.10.10/bin/python /build/llvm/utils/lit/lit.py -svj64 --no-progress-bar --param llvm_site_config=/build/llvm/build/test/lit.site.cfg --param llvm_unit_site_config=/build/llvm/build/test/Unit/lit.site.cfg /build/llvm/build/test
-- Testing: 21448 tests, 64 threads --

Testing Time: 22.24s
  Expected Passes    : 20627
  Expected Failures  : 131
  Unsupported Tests  : 690
```

So it looks to me like LLVM 5, unlike LLVM 6, doesn't skip any tests as "unsupported" if psutil is missing.
