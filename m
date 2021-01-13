From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dhall-json, dhall-lsp-server, dhall-yaml: unmark as broken
Date: Wed, 13 Jan 2021 01:03:51 +0000
Message-ID: <109126.c759134760@nixpkgs.nixlore.dev>
In-Reply-To: <109126@nixpkgs.nixlore.dev>
References: <109126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109126#issuecomment-759134760
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense, thanks.

The situation with `dhall-yaml` on macOS actually seems to be nondeterministic. On the initial attempt I got a property test failure (looks like a timeout):
```
Test suite expected-fail-hh-tests: RUNNING...
Expected Hedgehog Failures
  good:                                OK
      ✓ good passed 100 tests.
  rarely good:                         FAIL (expected)
      ✗ rarely good failed at tests/TestExpectedFailsHH.hs:22:7
        after 20 tests and 7 shrinks.

           ┏━━ tests/TestExpectedFailsHH.hs ━━━
        16 ┃ main = defaultMain $
        17 ┃   localOption (mkTimeout 1000000) $  -- 1s
        18 ┃   testGroup "Expected Hedgehog Failures" $
        19 ┃   [ testProperty "good" $ property $ success
        20 ┃   , expectFail $ testProperty "rarely good" $ property $ do
        21 ┃       xs <- forAll $ Gen.list (Range.linear 0 10) Gen.alpha
           ┃       │ "ab"
        22 ┃       reverse xs === xs
           ┃       ^^^^^^^^^^^^^^^^^
           ┃       │ ━━━ Failed (- lhs) (+ rhs) ━━━
           ┃       │ - "ba"
           ┃       │ + "ab"
        23 ┃
        24 ┃   -- n.b. uncomment this to observe the results of a test that was
        25 ┃   -- expected to fail but actually passes.
        26 ┃   -- , expectFail $ testProperty "surprisingly good" $ property $ success
        27 ┃
        28 ┃   , expectFail $ testProperty "giving up" $ property $ discard
        29 ┃
        30 ┃   , expectFail $ expectFail $ testProperty "the failure of a failure is my good" $
        31 ┃     property $ success
        32 ┃
        33 ┃   , expectFail $ testProperty "throws failure" $
        34 ┃     property $ fail "bad"
        35 ┃
        36 ┃   , expectFail $ testProperty "too slow" $
        37 ┃     property $ do
        38 ┃       liftIO $ threadDelay 2000000
        39 ┃       success
        40 ┃   ]

        This failure can be reproduced by running:
        > recheck (Size 19) (Seed 5642567062686654521 2315004385954815959) rarely good

    Use '--hedgehog-replay "Size 19 Seed 5642567062686654521 2315004385954815959"' to reproduce.
     (expected failure)
  giving up:                           FAIL (expected)
      ⚐ giving up gave up after 100 discards, passed 0 tests. (expected failure)
  the failure of a failure is my good: OK (unexpected) (expected)
      ✓ the failure of a failure is my good passed 100 tests. (unexpected success) (expected failure)
  throws failure:                      FAIL (expected)
      ✗ throws failure failed
        after 1 test.

        bad

        This failure can be reproduced by running:
        > recheck (Size 0) (Seed 16711140964275765960 10244931594257750943) throws failure

    Use '--hedgehog-replay "Size 0 Seed 16711140964275765960 10244931594257750943"' to reproduce.
     (expected failure)
  too slow:                            TIMEOUT (1.00s)
    Timed out after 1s

1 out of 6 tests failed (1.01s)
Test suite expected-fail-hh-tests: FAIL
Test suite logged to:
dist/test/tasty-expected-failure-0.12.2-expected-fail-hh-tests.log
Test suite expected-fail-tests: RUNNING...
Test suite expected-fail-tests: PASS
Test suite logged to:
dist/test/tasty-expected-failure-0.12.2-expected-fail-tests.log
1 of 2 test suites (1 of 2 test cases) passed.
builder for '/nix/store/zncw1gprsqm29cn2ij01s8rdl3h9hbfm-tasty-expected-failure-0.12.2.drv' failed with exit code 1
cannot build derivation '/nix/store/hvyiadbq6933n9h5arai9dqzcjbdqkjs-dhall-yaml-1.2.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hvyiadbq6933n9h5arai9dqzcjbdqkjs-dhall-yaml-1.2.4.drv' failed
```
but when I reran just now it succeeded 🤷 . Maybe best to disable tests when we hit nondetermistic behavior. In any case, considering your advice above, seems like the right thing to leave this for a future PR.
