From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] perl: 5.34.1 -> 5.36.0, perldevel: 5.35.9 -> 5.37.0, perl-cross: 31dac3e2 -> c8760457
Date: Mon, 01 Aug 2022 23:20:30 +0000
Message-ID: <176320.c1201832199@nixpkgs.nixlore.dev>
In-Reply-To: <176320@nixpkgs.nixlore.dev>
References: <176320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176320#issuecomment-1201832199
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Testing some builds on x86_64-linux after rebasing to staging at a3b3912772e6b80e12e1eb86f14c60776b71b03f:
- [x] perl
- [x] pkgsCross.aarch64-multiplatform.perlPackages.NetDBus
- [x] hydra-unstable
  - perlPackages.BKeywords: 1.22 -> 1.24 
  - perlPackages.DBIxClass: 0.082842 -> 0.082843
- [ ] nixos/tests/switch-test.nix fails, seems unrelated this PR
   ```
   error: builder for '/nix/store/53c1lv712f443s79xfqzx1zajwkmqx83-python3.10-eventlet-0.33.1.drv' failed with exit code 1; 
   [..]                                                                                               
       > FAILED tests/patcher_test.py::test_fork_after_monkey_patch - AssertionError: ...                                                                                                      
       > = 1 failed, 563 passed, 120 skipped, 16 deselected, 2483 warnings in 114.39s (0:01:54) =                                                                                            
   ```
