From: "dainslef" <dainslef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: builder for '/nix/store/8mzicrff2qpz8bhqlx8rkw7pvnmpbpla-python3.9-deepdiff-5.7.0.drv' failed with exit code 1
Date: Sat, 21 May 2022 14:55:34 +0000
Message-ID: <173897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173897
X-GitHub-Login: dainslef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. I just try to upgrade my OS to the latest version.
2. Build failed with message `error: builder for '/nix/store/8mzicrff2qpz8bhqlx8rkw7pvnmpbpla-python3.9-deepdiff-5.7.0.drv' failed with exit code 1`.

### Build log
```
============================= test session starts ==============================
platform linux -- Python 3.9.12, pytest-7.1.1, pluggy-1.0.0
rootdir: /build/source, configfile: pytest.ini
...
collected 653 items                                                            

tests/test_anyset.py .....                                               [  0%]
tests/test_cache.py ss....                                               [  1%]
tests/test_command.py .......................                            [  5%]
tests/test_delta.py .................................................... [ 13%]
...................................                                      [ 18%]
tests/test_diff_math.py ....                                             [ 19%]
tests/test_diff_numpy.py ............                                    [ 20%]
tests/test_diff_other.py .........                                       [ 22%]
tests/test_diff_text.py ................................................ [ 29%]
........................................................sss............. [ 40%]
...................                                                      [ 43%]
tests/test_diff_tree.py .............s                                   [ 45%]
tests/test_distance.py ...............................F......            [ 51%]
tests/test_hash.py ..................................................... [ 59%]
...........................                                              [ 63%]
tests/test_helper.py ...................................                 [ 69%]
tests/test_ignore_order.py ............................................. [ 76%]
..................                                                       [ 78%]
tests/test_lfucache.py ....                                              [ 79%]
tests/test_model.py .....................                                [ 82%]
tests/test_operators.py ......                                           [ 83%]
tests/test_path.py ............                                          [ 85%]
tests/test_search.py ................................................... [ 93%]
..........                                                               [ 94%]
tests/test_serialization.py ..................................           [100%]

=================================== FAILURES ===================================
_ TestDeepDistance.test_get_numeric_types_distance[num11-num21-1-0.002707370659621624] _

self = <tests.test_distance.TestDeepDistance object at 0x7fffce187fa0>
num1 = datetime.datetime(2022, 5, 21, 14, 45, 15, 637294)
num2 = datetime.datetime(2022, 8, 29, 14, 45, 15, 637297), max_ = 1
expected = 0.002707370659621624

    @pytest.mark.parametrize('num1, num2, max_, expected', [
        (10, -10.1, .3, 0.3),
        (datetime.datetime.utcnow(), datetime.datetime.utcnow() + datetime.timedelta(days=100), 1, 0.002707370659621624),
        (1589703146.9556487, 1001589703146.9557, 1, 0.9968306702929068),
        (datetime.time(10, 11), datetime.time(12, 11), .5, 0.0447093889716),
        (datetime.timedelta(days=2), datetime.timedelta(12, 11), .5, 0.35714415626180646),
        (datetime.date(2018, 1, 1), datetime.date(2020, 1, 10), 1, 0.0005013129787148886),
    ])
    def test_get_numeric_types_distance(self, num1, num2, max_, expected):
        result = get_numeric_types_distance(num1, num2, max_)
>       assert abs(expected - result) < 0.0001
E       assert 0.00010097970492985468 < 0.0001
E        +  where 0.00010097970492985468 = abs((0.002707370659621624 - 0.0026063909546917693))

tests/test_distance.py:220: AssertionError
=========================== short test summary info ============================
FAILED tests/test_distance.py::TestDeepDistance::test_get_numeric_types_distance[num11-num21-1-0.002707370659621624]
=================== 1 failed, 646 passed, 6 skipped in 8.28s ===================
error: builder for '/nix/store/8mzicrff2qpz8bhqlx8rkw7pvnmpbpla-python3.9-deepdiff-5.7.0.drv' failed with exit code 1
...
```
### Additional context
The same build failed problem takes place in all of my devices.
I first find this build failed problem two days ago.

### Notify maintainers
@Mic92

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.17.7-zen1, NixOS, 22.05 (Quokka), 22.05pre378063.1d7db1b9e4c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173897
