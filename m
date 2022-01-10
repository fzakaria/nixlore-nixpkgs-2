From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: notmuch fails to build on master
Date: Mon, 10 Jan 2022 16:03:05 +0000
Message-ID: <154297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154297
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The build is failing on master; it has been reproduced at c9248a6d87ce071fc7538dc5358b60ce86092e49.

An example of the failure is below:
```console
T670-duplicate-mid: Testing duplicate message ids
 PASS   at most 1 thread-id per xapian document
 PASS   search: first indexed subject preserved
 BROKEN First subject preserved in notmuch-show (json)
        --- T670-duplicate-mid.3.expected       2022-01-10 15:49:39.334299463 +0000
        +++ T670-duplicate-mid.3.output 2022-01-10 15:49:39.334299463 +0000
        @@ -2,6 +2,7 @@
             [
                 [
                     {
        +                "crypto": {},
                         "date_relative": "2001-01-05",
                         "excluded": false,
                         "filename": [
        @@ -12,7 +13,7 @@
                         "headers": {
                             "Date": "GENERATED_DATE",
                             "From": "Notmuch Test Suite <test_suite@notmuchmail.org>",
        -                    "Subject": "message 1",
        +                    "Subject": "message 0",
                             "To": "Notmuch Test Suite <test_suite@notmuchmail.org>"
                         },
                         "id": "XXXXX",
 PASS   Search for second subject
 BROKEN Regexp search for second subject
        --- T670-duplicate-mid.5.EXPECTED       2022-01-10 15:49:39.352299871 +0000
        +++ T670-duplicate-mid.5.OUTPUT 2022-01-10 15:49:39.352299871 +0000
        @@ -1,3 +0,0 @@
        -MAIL_DIR/copy0
        -MAIL_DIR/copy1
        -MAIL_DIR/copy2
 PASS   search for body in duplicate file
 PASS   reindex drops terms in duplicate file
 PASS   reindex choses subject from first filename
 PASS   Deleted first duplicate file does not stop notmuch show from working
...

Notmuch test suite complete.
1537/1559 tests passed.
6 broken tests failed as expected.
16 tests failed.
All tests in 2 files skipped.
ERROR: some tests failed; first failed returned error code 1
make: *** [test/Makefile.local:75: test] Error 1
```
There is a new release (`0.34.3`) which also doesn't pass, so I didn't send the PR as it'd fail on CI.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-build -A notmuch`

### Notify maintainers

@flokli
@puckipedia

---
GitHub: https://github.com/NixOS/nixpkgs/issues/154297
