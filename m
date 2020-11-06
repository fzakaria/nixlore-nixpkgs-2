From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Slither analyzer
Date: Fri, 06 Nov 2020 01:44:16 +0000
Message-ID: <102966.c722754657@nixpkgs.nixlore.dev>
In-Reply-To: <102966@nixpkgs.nixlore.dev>
References: <102966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102966#issuecomment-722754657
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 102966` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python37Packages.slither-analyzer
- slither-analyzer (python38Packages.slither-analyzer)

  2 packages built:

- python37Packages.crytic-compile
- python38Packages.crytic-compile
```
Obtained result:                                                                                                                                                                  [25/45811]  Warning: (105-123): Error trying to invoke SMT solver.                                                                                                                                                                                                                                                                                                                                /solidity/test/boostTest.cpp(109): error: in "smtCheckerTests/operators/compound_assignment_division_3": Test expectation mismatch.                                                         Expected result:                                                                                                                                                                              Warning: (194-213): Assertion violation happens here                                                                                                                                      Obtained result:                                                                                                                                                                              Warning: (171-190): Error trying to invoke SMT solver.                                                                                                                                      Warning: (194-213): Error trying to invoke SMT solver.                                                                                                                                      Warning: (194-213): Assertion violation happens here                                                                                                                                                                                                                                                                                                                                  /solidity/test/boostTest.cpp(109): error: in "smtCheckerTests/operators/division_truncates_correctly_3": Test expectation mismatch.                                                         Expected result:                                                                                                                                                                              Success                                                                                                                                                                                   Obtained result:                                                                                                                                                                              Warning: (106-125): Error trying to invoke SMT solver.

/solidity/test/boostTest.cpp(109): error: in "smtCheckerTests/operators/division_truncates_correctly_1": Test expectation mismatch.
Expected result:
  Success
Obtained result:
  Warning: (107-125): Error trying to invoke SMT solver.

/solidity/test/boostTest.cpp(109): error: in "smtCheckerTests/operators/delete_array_index_2d": Test expectation mismatch.
Expected result:
  Warning: (174-194): Assertion violation happens here
Obtained result:
  Success

/solidity/test/boostTest.cpp(109): error: in "smtCheckerTests/operators/division_truncates_correctly_5": Test expectation mismatch.
Expected result:
  Success
Obtained result:
  Warning: (107-125): Error trying to invoke SMT solver.
```
Those solc tests are so flaky and my nixpkgs-review always fails to build the package.
