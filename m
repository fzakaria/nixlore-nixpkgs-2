From: "katrinafyi" <katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: testVersion: fails when version string starts with hyphens
Date: Tue, 12 Sep 2023 14:48:15 +0000
Message-ID: <254770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254770
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[testers.testVersion](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/testers/default.nix) fails when the version string begins with - or --. The tester uses grep to find a version string within a command's output and, in these cases, it's being treated as an option.

### Steps To Reproduce
If we wanted to test hello supports --greeting, we might try this:
```nix
  passthru.tests.hello = testers.testVersion {
    package = hello;
    command = ''hello --help'';
    version = ''--greeting'';
  };
```
This test fails with
```
grep: unrecognized option '--greeting'
```
Similar errors occur with single hyphens.

### Expected behavior
This test should pass since --greeting is within hello --help. An easy fix might be to add a -- sentinel argument.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254770
