From: "jleightcap" <jleightcap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yosys: 0.28 -> 0.29
Date: Wed, 10 May 2023 14:09:39 +0000
Message-ID: <226492.c1542283871@nixpkgs.nixlore.dev>
In-Reply-To: <226492@nixpkgs.nixlore.dev>
References: <226492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226492#issuecomment-1542283871
X-GitHub-Login: jleightcap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note the current tests seem to fail on `aarch64-darwin`:

```
error: codesign_allocate: can't open file: /private/tmp/nix-build-yosys-0.29.drv-0/source/tests/tools/cmp_tbdata (No such file or directory)
libc++abi: terminating with uncaught exception of type std::runtime_error: codesign_failed: 1
/nix/store/6nbdvdjik5yks4ssnycvlj473vzll5jb-post-link-sign-hook: line 4: 64914 Abort trap: 6           CODESIGN_ALLOCATE=codesign_allocate /nix/store/wjyvc2iik0lgjlz8rw5x4wa1his9knv5-sigtool-0.1.3/bin/codesign -f -s - "$linkerOutput"
clang-11: error: linker command failed with exit code 134 (use -v to see invocation)
make[1]: *** [../tools/autotest.mk:10: asgn_binop.sv] Error 1
make[1]: *** Waiting for unfinished jobs....
libc++abi: terminating with uncaught exception of type std::runtime_error: opening input file: No such file or directory
/nix/store/6nbdvdjik5yks4ssnycvlj473vzll5jb-post-link-sign-hook: line 4: 64932 Abort trap: 6           CODESIGN_ALLOCATE=codesign_allocate /nix/store/wjyvc2iik0lgjlz8rw5x4wa1his9knv5-sigtool-0.1.3/bin/codesign -f -s - "$linkerOutput"
clang-11: error: linker command failed with exit code 134 (use -v to see invocation)
make[1]: *** [../tools/autotest.mk:10: lesser_size_cast.sv] Error 1
error: codesign_allocate: libc++abi: terminating with uncaught exception of type std::runtime_error: opening input file: No such file or directory
can't open file: /private/tmp/nix-build-yosys-0.29.drv-0/source/tests/tools/cmp_tbdata (No such file or directory)
/nix/store/6nbdvdjik5yks4ssnycvlj473vzll5jb-post-link-sign-hook: line 4: 64938 Abort trap: 6           CODESIGN_ALLOCATE=codesign_allocate /nix/store/wjyvc2iik0lgjlz8rw5x4wa1his9knv5-sigtool-0.1.3/bin/codesign -f -s - "$linkerOutput"
libc++abi: terminating with uncaught exception of type std::runtime_error: codesign_failed: 1
clang-11: error: linker command failed with exit code 134 (use -v to see invocation)
/nix/store/6nbdvdjik5yks4ssnycvlj473vzll5jb-post-link-sign-hook: line 4: 64915 Abort trap: 6           CODESIGN_ALLOCATE=codesign_allocate /nix/store/wjyvc2iik0lgjlz8rw5x4wa1his9knv5-sigtool-0.1.3/bin/codesign -f -s - "$linkerOutput"
clang-11: error: linker command failed with exit code 134 (use -v to see invocation)
make[1]: *** [../tools/autotest.mk:10: matching_end_labels.sv] Error 1
make[1]: *** [../tools/autotest.mk:10: local_loop_var.sv] Error 1
```
