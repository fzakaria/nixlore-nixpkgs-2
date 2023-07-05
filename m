From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.libusermetrics: init at 1.3.0
Date: Wed, 05 Jul 2023 14:58:28 +0000
Message-ID: <241335.c1621939419@nixpkgs.nixlore.dev>
In-Reply-To: <241335@nixpkgs.nixlore.dev>
References: <241335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241335#issuecomment-1621939419
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gets stuck during the teardown of the test environment. The `QProcess:` messages come in ~ 1 minute intervals
```
********* Start testing of QmlTests *********
Config: Using QtTest library 5.15.9, Qt 5.15.9 (x86_64-little_endian-lp64 shared (dynamic) release build; by GCC 12.3.0), unknown unknown
PASS   : QmlTests::Increment::initTestCase()
PASS   : QmlTests::Increment::test_metric()
PASS   : QmlTests::Increment::cleanupTestCase()
Totals: 3 passed, 0 failed, 0 skipped, 0 blacklisted, 26ms
********* Finished testing of QmlTests *********
QProcess: Destroyed while process ("/build/source/build/src/usermetricsservice/usermetricsservice") is still running.
QProcess: Destroyed while process ("dbus-daemon") is still running.
QProcess: Destroyed while process ("dbus-daemon") is still running.
```

Same thing happens in the [Debian build logs](https://buildd.debian.org/status/fetch.php?pkg=libusermetrics&arch=amd64&ver=1.3.0-1&stamp=1675560182&raw=0). Not sure where the problem lies, but as long as it reliably resolves itself it's not *really* a critical problem.
