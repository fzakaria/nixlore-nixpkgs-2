From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: khal won't build on master because of failing tests
Date: Wed, 07 Dec 2022 16:09:15 +0000
Message-ID: <205014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205014
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. switch to the `master` branch
2. `nix-build -A khal`

### Build log
```
>       assert create_timezone(bogota, atime, atime).to_ical().split(b'\r\n') == vbogota
>       assert create_timezone(bogota, atime, atime).to_ical().split(b'\r\n') == vbogota
E       AssertionError: assert [b'BEGIN:VTIM...M:-0400', ...] == [b'BEGIN:VTIM...AME:-05', ...]
E       AssertionError: assert [b'BEGIN:VTIM...M:-0400', ...] == [b'BEGIN:VTIM...AME:-05', ...]
E         At index 4 diff: b'TZNAME:-05' != b'RDATE:20380118T221407'
E         At index 4 diff: b'TZNAME:-05' != b'RDATE:20380118T221407'
E         Right contains one more item: b''
E         Right contains one more item: b''
E         Use -v to get more diff
E         Use -v to get more diff


tests/vtimezone_test.py:81: AssertionError
tests/vtimezone_test.py:81: AssertionError
=========================== short test summary info ============================
=========================== short test summary info ============================
FAILED tests/event_test.py::test_event_no_dst - AssertionError: assert ('VCAL...
FAILED tests/event_test.py::test_event_no_dst - AssertionError: assert ('VCAL...
FAILED tests/vtimezone_test.py::test_bogota - AssertionError: assert [b'BEGIN...
FAILED tests/vtimezone_test.py::test_bogota - AssertionError: assert [b'BEGIN...
====== 2 failed, 302 passed, 3 deselected, 1 xfailed, 2 xpassed in 3.05s =======
====== 2 failed, 302 passed, 3 deselected, 1 xfailed, 2 xpassed in 3.05s =======
```

### Notify maintainers

@gebner @fabaff 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.10-200.fc36.x86_64, Fedora Linux, 36 (Workstation Edition), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - nixpkgs: `/home/cassou/Documents/projects/nix-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/205014
