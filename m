From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tests.nixpkgs-check-by-name: Fix non-deterministic test failures
Date: Fri, 22 Sep 2023 22:15:05 +0000
Message-ID: <256774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256774
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Fixes https://github.com/NixOS/nixpkgs/issues/256773 by not running tests in parallel.

This was an oversight in https://github.com/NixOS/nixpkgs/pull/254435, where I started setting an environment variable in the tests: https://github.com/NixOS/nixpkgs/blob/929f1197066e11c014dc9355ac013718d8c3e295/pkgs/test/nixpkgs-check-by-name/src/main.rs#L163

which is problematic because the [same process is used](https://doc.rust-lang.org/book/ch11-02-running-tests.html#running-tests-in-parallel-or-consecutively) to run the tests in parallel.

## Things done
- [x] Was able to reproduce the failure before by running the build a couple times
- [x] Am not able to reproduce the failure anymore

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256774
base-commit: 929f1197066e11c014dc9355ac013718d8c3e295
