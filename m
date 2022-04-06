From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stripe-cli: 1.8.4 -> 1.8.8
Date: Wed, 06 Apr 2022 21:06:09 +0000
Message-ID: <167586.c1090807135@nixpkgs.nixlore.dev>
In-Reply-To: <167586@nixpkgs.nixlore.dev>
References: <167586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167586#issuecomment-1090807135
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test fail with:
```
=== RUN   TestLookUpLatestVersion
    plugin_test.go:19:
                Error Trace:    plugin_test.go:19
                Error:          Not equal:
                                expected: "2.0.1"
                                actual  : ""

                                Diff:
                                --- Expected
                                +++ Actual
                                @@ -1 +1 @@
                                -2.0.1
                                +
                Test:           TestLookUpLatestVersion
--- FAIL: TestLookUpLatestVersion (0.00s)
=== RUN   TestInstall
installing 'appA' v2.0.1...
could not install plugin 'appA': Could not locate a valid checksum for appA version 2.0.1
    plugin_test.go:30:
                Error Trace:    plugin_test.go:30
                Error:          Expected nil, but got: &errors.errorString{s:"Could not locate a valid checksum for appA version 2.0.1"}
                Test:           TestInstall
--- FAIL: TestInstall (0.00s)
=== RUN   TestInstallFailsIfChecksumCouldNotBeFound
installing 'appA' v0.0.0...
could not install plugin 'appA': Could not locate a valid checksum for appA version 0.0.0
--- PASS: TestInstallFailsIfChecksumCouldNotBeFound (0.00s)
=== RUN   TestInstallationFailsIfChecksumDoesNotMatch
installing 'appB' v1.2.1...
could not install plugin 'appB': Could not locate a valid checksum for appB version 1.2.1
    plugin_test.go:62:
                Error Trace:    plugin_test.go:62
                Error:          Error message not equal:
                                expected: "installed plugin 'appB' could not be verified, aborting installation"
                                actual  : "Could not locate a valid checksum for appB version 1.2.1"
                Test:           TestInstallationFailsIfChecksumDoesNotMatch
--- FAIL: TestInstallationFailsIfChecksumDoesNotMatch (0.00s)
=== RUN   TestInstallCleansOtherVersionsOfPlugin
installing 'appA' v0.0.1...
could not install plugin 'appA': Could not locate a valid checksum for appA version 0.0.1
    plugin_test.go:80:
                Error Trace:    plugin_test.go:80
                Error:          Expected nil, but got: &errors.errorString{s:"Could not locate a valid checksum for appA version 0.0.1"}
                Test:           TestInstallCleansOtherVersionsOfPlugin
--- FAIL: TestInstallCleansOtherVersionsOfPlugin (0.00s)
=== RUN   TestInstallDoesNotCleanIfInstallFails
installing 'appA' v2.0.1...
could not install plugin 'appA': Could not locate a valid checksum for appA version 2.0.1
    plugin_test.go:106:
                Error Trace:    plugin_test.go:106
                Error:          Expected nil, but got: &errors.errorString{s:"Could not locate a valid checksum for appA version 2.0.1"}
                Test:           TestInstallDoesNotCleanIfInstallFails
--- FAIL: TestInstallDoesNotCleanIfInstallFails (0.00s)
```
