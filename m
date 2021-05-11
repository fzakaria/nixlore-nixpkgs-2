From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.behave: disable tests
Date: Tue, 11 May 2021 12:36:07 +0000
Message-ID: <122577.c838398662@nixpkgs.nixlore.dev>
In-Reply-To: <122577@nixpkgs.nixlore.dev>
References: <122577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122577#issuecomment-838398662
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Copy paste of the test that was failing:
```
FAILURE in step 'the file "test_results/TESTS-bob.xml" should contain' (issue.features/issue0330.feature:82):
Assertion Failed:
Expected: a string containing '<testsuite errors="0" failures="0" name="bob.Bob" skipped="1" tests="1" time="0.0">'
     but: was '<testsuite name="bob.Bob" tests="1" errors="0" failures="0" skipped="1" time="0.0"><testcase classname="bob.Bob" name="Bob1" status="skipped" time="0"><skipped /><system-out>\n<![CDATA[\n@scenario.begin\nScenario: Bob1\nGiven another step passes ... skipped in 0.000s\n@scenario.end\n--------------------------------------------------------------------------------\n]]>\n</system-out></testcase></testsuite>'

Captured stdout:
DIFF (+ ACTUAL, - EXPECTED):
- <testsuite errors="0" failures="0" name="bob.Bob" skipped="1" tests="1" time="0.0">
+ <testsuite name="bob.Bob" tests="1" errors="0" failures="0" skipped="1" time="0.0"><testcase classname="bob.Bob" name="Bob1" status="skipped" time="0"><skipped /><system-out>
+ <![CDATA[
+ @scenario.begin
+   Scenario: Bob1
+     Given another step passes ... skipped in 0.000s
+
+ @scenario.end
+ --------------------------------------------------------------------------------
+ ]]>
+ </system-out></testcase></testsuite>
--------------------------------------------------------------------------------


Failing scenarios:
  issue.features/issue0330.feature:74  Junit report for skipped feature is created with --show-skipped

67 features passed, 2 failed, 1 skipped, 26 untested
173 scenarios passed, 1 failed, 1 skipped, 63 untested
841 steps passed, 1 failed, 6 skipped, 0 undefined, 376 untested
```
