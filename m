From: "MarekPasnikowski" <MarekPasnikowski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failure of LLVM build from source (missing zlib module)
Date: Fri, 30 Oct 2020 22:50:26 +0000
Message-ID: <102195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102195
X-GitHub-Login: MarekPasnikowski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Greetings.

I have only recently discoverd NixOS and I already like it a lot.

I am now trying to rebuild my installation of Nightingale with hardware specific optimizations (march=znver1, etc.). I have encountered a wall which I am not able to clear: LLVM build fails some tests due to a missing "module". Here's a sample error message:
```
: 'RUN: at line 8';   /build/llvm/build/bin/llvm-readobj --sections /build/llvm/build/test/tools/llvm-objcopy/ELF/Output/strict-no-add.test.tmp2 | /build/llvm/build/bin/FileCheck --check-prefix=SECS /build/llvm/test/tools/llvm-objcopy/ELF/strict-no-add.test
--
Exit Code: 1

Command Output (stderr):
--
Traceback (most recent call last):
  File "/build/llvm/test/tools/llvm-objcopy/ELF/../Inputs/ungzip.py", line 1, in <module>
    import gzip
  File "/nix/store/abllfxv9k8wxl223q03mfzmkj0z9frj3-python3-3.8.5/lib/python3.8/gzip.py", line 9, in <module>
    import zlib
ModuleNotFoundError: No module named 'zlib'

```
I had tried to declare in a number of ways to install packages with zlib in their name, but nothing worked. Also, I strictly use the declarative paradigm - I really want to have my system defined only through the .nix files.

I suspect that LLVM build actually depends on zlib, but it is not specified in the dependencies, which leads to the failure. I have observed this failure in both version 7 and 10.

By the way: It is still impossible to browse through the closed issues in this Github repository. If this kind of problem had been reported, then I can not know it.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/102195
