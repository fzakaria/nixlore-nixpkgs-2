From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] libreoffice*: update and fix build
Date: Fri, 12 Nov 2021 13:45:29 +0000
Message-ID: <145589.c967129298@nixpkgs.nixlore.dev>
In-Reply-To: <145589@nixpkgs.nixlore.dev>
References: <145589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145589#issuecomment-967129298
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the test failure for libreoffice-qt:

```
[_RUN_____] TestBreakIterator::testLineBreaking
TestBreakIterator::testLineBreaking finished in: 1ms
[_RUN_____] TestBreakIterator::testWordBoundaries
TestBreakIterator::testWordBoundaries finished in: 5ms
[_RUN_____] TestBreakIterator::testGraphemeIteration
TestBreakIterator::testGraphemeIteration finished in: 0ms
[_RUN_____] TestBreakIterator::testWeak
TestBreakIterator::testWeak finished in: 0ms
[_RUN_____] TestBreakIterator::testAsian
TestBreakIterator::testAsian finished in: 0ms
[_RUN_____] TestBreakIterator::testThai
TestBreakIterator::testThai finished in: 1ms
[_RUN_____] TestBreakIterator::testLao
/build/libreoffice-7.2.2.2/i18npool/qa/cppunit/test_breakiterator.cxx:865:TestBreakIterator::testLao
equality assertion failed
- Expected: 9
- Actual  : 12

TestBreakIterator::testLao finished in: 1ms
[_RUN_____] TestBreakIterator::testJapanese
TestBreakIterator::testJapanese finished in: 0ms
[_RUN_____] TestBreakIterator::testChinese
TestBreakIterator::testChinese finished in: 0ms
test_breakiterator.cxx:865:Assertion
Test name: TestBreakIterator::testLao
equality assertion failed
- Expected: 9
- Actual  : 12

Failures !!!
Run: 9   Failure total: 1   Failures: 1   Errors: 0
[CUT] package2_test

Error: a unit test failed, please do one of:

make CppunitTest_i18npool_test_breakiterator CPPUNITTRACE="gdb --args"
    # for interactive debugging on Linux
make CppunitTest_i18npool_test_breakiterator VALGRIND=memcheck
    # for memory checking
make CppunitTest_i18npool_test_breakiterator DEBUGCPPUNIT=TRUE
    # for exception catching

You can limit the execution to just one particular test by:

make CPPUNIT_TEST_NAME="testXYZ" ...above mentioned params...

```
