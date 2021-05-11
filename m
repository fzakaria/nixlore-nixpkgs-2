From: "arijoon" <arijoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `solc` package fails during testing phase post build
Date: Tue, 11 May 2021 11:20:42 +0000
Message-ID: <122568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122568
X-GitHub-Login: arijoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`solc` package installation fails post build during testing phase

**To Reproduce**
Steps to reproduce the behavior:
1. Attempt to install `solc` package

**Expected behavior**
Install package

**Additional context**
Ubuntu 20.10

**Notify maintainers**
@dbrock @akru @lionello @sifmelcara 

**Metadata**
```
0%   10   20   30   40   50   60   70   80   90   100%
|----|----|----|----|----|----|----|----|----|----|
***********/solidity/test/boostTest.cpp(114): error: in "yulOptimizerTests/reasoningBasedSimplifier/addmod": Test expectation mismatch.
Expected result:
  step: reasoningBasedSimplifier

  {
      let x := calldataload(0)
      let y := calldataload(32)
      let z := calldataload(64)
      let result := addmod(x, y, z)
      if 0 { }
      if and(and(lt(x, 1000), lt(y, 1000)), lt(z, 1000)) { if 1 { sstore(0, 9) } }
      if and(and(gt(x, sub(0, 5)), gt(y, sub(0, 2))), eq(z, 3)) { if 0 { } }
  }
Obtained result:
  step: reasoningBasedSimplifier

  {
      let x := calldataload(0)
      let y := calldataload(32)
      let z := calldataload(64)
      let result := addmod(x, y, z)
      if 0 { }
      if and(and(lt(x, 1000), lt(y, 1000)), lt(z, 1000))
      {
          if eq(result, mod(add(x, y), z)) { sstore(0, 9) }
      }
      if and(and(gt(x, sub(0, 5)), gt(y, sub(0, 2))), eq(z, 3)) { if 0 { } }
  }

****************************************

*** 1 failure is detected in the test module "SolidityTests"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122568
