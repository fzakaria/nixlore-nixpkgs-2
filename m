From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.10.2_=E2=86=92_1.12.2?=
Date: Sun, 17 Oct 2021 12:43:40 +0000
Message-ID: <141913.c945112132@nixpkgs.nixlore.dev>
In-Reply-To: <141913@nixpkgs.nixlore.dev>
References: <141913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141913#issuecomment-945112132
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah neat, certainly learning a lot. :)

The particular test in your diff for example seems to pass in isolation.
```
$ nix-build nixos/tests/installed-tests -A flatpak
these derivations will be built:
  /nix/store/qqa8z7bdbcshh39r43iibnhh2wkni51y-nixos-test-driver-flatpak-1.12.2.drv
  /nix/store/3rk0sirnls01hqmby2a6cic7r2jrr5rv-vm-test-run-flatpak-1.12.2.drv
[...]
machine # [  116.775992] polkitd[808]: Registered Authentication Agent for unix-process:4520:11670 (system bus name :1.100 [/nix/store/cqpw1cz1bk2x584b2sll6v9dvb5x47h2-flatpak-1.12.2/bin/.flatpak-wrapped_ --user install -y --bundle org.test.Hello.flatpak], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  117.159945] .flatpak-wrapped_[4520]: user: Updated app/org.test.Hello/x86_64/master from hello-origin
machine # [  117.350645] polkitd[808]: Unregistered Authentication Agent for unix-process:4520:11670 (system bus name :1.100, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  117.454963] polkitd[808]: Registered Authentication Agent for unix-process:4551:11737 (system bus name :1.104 [/nix/store/cqpw1cz1bk2x584b2sll6v9dvb5x47h2-flatpak-1.12.2/bin/.flatpak-wrapped_ remotes -d], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  117.470233] polkitd[808]: Unregistered Authentication Agent for unix-process:4551:11737 (system bus name :1.104, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [  117.710966] gnome-desktop-testing-runner[964]: PASS: flatpak/test-oci-registry@user.wrap.test
machine # [  117.786721] gnome-desktop-testing-runner[964]: SUMMARY: total=1; passed=1; skipped=0; failed=0; user=41.6s; system=11.6s; maxrss=439728
(107.99 seconds)
(118.35 seconds)
test script finished in 118.39s
clean up
kill machine (pid 8)
(0.00 seconds)
/nix/store/1b8p2f6gzz0b4ccjr3dq2dgzabnbamfn-vm-test-run-flatpak-1.12.2
```
I tried the same with `flatpak/test-basic.sh.test` and this seems to give a more useful output:
```
[...]
machine: must succeed: gnome-desktop-testing-runner --timeout 3600 flatpak/test-basic.sh.test -d '/nix/store/g8wa7bj2n3wjmng0lz2gl9mzs0z2ylar-flatpak-1.12.2-installedTests/share' 2>&1
machine # [   11.178958] polkitd[812]: Registered Authentication Agent for unix-process:1012:1112 (system bus name :1.10 [/nix/store/cqpw1cz1bk2x584b2sll6v9dvb5x47h2-flatpak-1.12.2/bin/.flatpak-wrapped_ i
nstall --help], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [   11.192642] polkitd[812]: Unregistered Authentication Agent for unix-process:1012:1112 (system bus name :1.10, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
 (disconnected from bus)
machine # [   11.331024] gnome-desktop-testing-runner[965]: FAIL: flatpak/test-basic.sh.test (Child process exited with code 1)
machine # [   11.339358] gnome-desktop-testing-runner[965]: SUMMARY: total=1; passed=0; skipped=0; failed=1; user=0.1s; system=0.1s; maxrss=12148
machine: output: Running test: flatpak/test-basic.sh.test
1..11
ok version
================ test-basic.sh:34 - version ================
ok help
================ test-basic.sh:40 - help ================
ok default arch
================ test-basic.sh:48 - default arch ================
ok print updated env
================ test-basic.sh:58 - print updated env ================
ok gl drivers
================ test-basic.sh:65 - gl drivers ================
# Usage:
#   /nix/store/cqpw1cz1bk2x584b2sll6v9dvb5x47h2-flatpak-1.12.2/bin/.flatpak-wrapped_ install [OPTION?] [LOCATION/REMOTE] [REF?] - Install applications or runtimes
File 'help_out2' doesn't match regexp 'flatpak install' at test-basic.sh:80
gpg-connect-agent: no running gpg-agent - starting '/nix/store/iy58si2bzmh5cirylgm2j8r8mmyh9zm4-gnupg-2.2.27/bin/gpg-agent'
gpg-connect-agent: waiting for the agent to come up ... (5s)
gpg-connect-agent: connection to agent established
OK closing connection
fusermount: failed to unmount /tmp/test-flatpak-9vwTgS/runtime/doc: No such file or directory
FAIL: flatpak/test-basic.sh.test (Child process exited with code 1)
SUMMARY: total=1; passed=0; skipped=0; failed=1; user=0.1s; system=0.1s; maxrss=12148
FAIL: flatpak/test-basic.sh.test (Child process exited with code 1)

Traceback (most recent call last):
  File "/nix/store/pnfqk9c4w65jwyp0fcskawp404r2lvim-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1304, in <module>
    driver.run_tests()
  File "/nix/store/pnfqk9c4w65jwyp0fcskawp404r2lvim-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1179, in run_tests
    self.test_script()
  File "/nix/store/pnfqk9c4w65jwyp0fcskawp404r2lvim-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1175, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 2, in <module>
  File "/nix/store/pnfqk9c4w65jwyp0fcskawp404r2lvim-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 615, in succeed
    raise Exception(
Exception: command `gnome-desktop-testing-runner --timeout 3600 flatpak/test-basic.sh.test -d '/nix/store/g8wa7bj2n3wjmng0lz2gl9mzs0z2ylar-flatpak-1.12.2-installedTests/share' 2>&1` failed (exit code 2)
clean up
kill machine (pid 8)
(0.00 seconds)
builder for '/nix/store/mvakdq03jpladcq95mzh3ykgb6mchxxw-vm-test-run-flatpak-1.12.2.drv' failed with exit code 1
error: build of '/nix/store/mvakdq03jpladcq95mzh3ykgb6mchxxw-vm-test-run-flatpak-1.12.2.drv' failed
```
As you suspected, the tests expect the output to say `flatpak` but instead we have `/nix/store/cqpw1cz1bk2x584b2sll6v9dvb5x47h2-flatpak-1.12.2/bin/.flatpak-wrapped_`.

What's the best way to fix this?

[Edit: Also here's output for test-prune.sh]
```
machine: must succeed: gnome-desktop-testing-runner --timeout 3600 flatpak/test-prune.sh.test -d '/nix/store/03k47ik1c2g4j5d7yqyhhq2jgl9zyw5p-flatpak-1.12.2-installedTests/share' 2>&1
machine # [   14.268227] polkitd[814]: Registered Authentication Agent for unix-process:1061:1419 (system bus name :1.10 [/nix/store/75f0nc7snz73wcqip3r6iss16x1hxsjy-flatpak-1.12.2/bin/.flatpak-wrapped_ build-update-repo --no-update-summary --no-update-appstream --prune --prune-depth=-1 repo], object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [   14.331295] polkitd[814]: Unregistered Authentication Agent for unix-process:1061:1419 (system bus name :1.10, object path /org/freedesktop/PolicyKit1/AuthenticationAgent, locale en_US.UTF-8)
machine # [   14.644244] gnome-desktop-testing-runner[969]: FAIL: flatpak/test-prune.sh.test (Child process exited with code 1)
machine # [   14.675348] gnome-desktop-testing-runner[969]: SUMMARY: total=1; passed=0; skipped=0; failed=1; user=0.2s; system=0.4s; maxrss=13512
machine: output: Running test: flatpak/test-prune.sh.test
1..5
commiting app1 depth 3
23e2f286d666cb2fa009195badf5c0c19bbf8090248910989f940ca73f43d8df
commiting app1 depth 2
bedd05b9dfb2438df8ad0cf016b9012e736ff942a8c0f78292d0292a42f41813
commiting app1 depth 1
0a376bad16d713dc14104faa715d7e663c0386da0c6c561c9f5abb81f4403432
commiting app2 depth 4
75e0eb3fe54c62588b996627f7d6125721abd21f7c09e112e9e1feefab7f5313
commiting app2 depth 3
cf2a914ff9fb3d65c65b6e39e0aaba068950254bb39d6ca26ffe42d7d7e90cc8
commiting app2 depth 2
30eeee0648f33646576bc8a3e026ba2b373857c1d17d9c77b5ba6fd23bdc9edf
commiting app2 depth 1
16eb437f33618943d95e00a1695282bd8b9b321643edc2a95463c3e7f2380a04
commiting app3 depth 3
4bdc4a26320b164ad779449eb4af6cf4f366ae13704bd4f23a6bea8dfa5b9caa
commiting app3 depth 2
480f7c0adeee85b0e2701b2fc435b2b027f7302c46193023437bf2e0d05472c9
commiting app3 depth 1
66263163346d2c8ed22a1caa17efd2388fa21db349f3705fbc4ac150bae434cf
OBJCOUNT orig-repo: 26 files + 23 dirtree + 10 commit + 2 dirmeta + 0 commitmeta2 == 61 objects
Pruning old commits
Total objects: 61
No unreachable objects
OBJCOUNT repo: 26 files + 23 dirtree + 10 commit + 2 dirmeta + 0 commitmeta2 == 71 objects
0 != 10 at test-prune.sh:113
gpg-connect-agent: no running gpg-agent - starting '/nix/store/iy58si2bzmh5cirylgm2j8r8mmyh9zm4-gnupg-2.2.27/bin/gpg-agent'
gpg-connect-agent: waiting for the agent to come up ... (5s)
gpg-connect-agent: connection to agent established
OK closing connection
fusermount: failed to unmount /tmp/test-flatpak-Gy4puH/runtime/doc: No such file or directory
FAIL: flatpak/test-prune.sh.test (Child process exited with code 1)
SUMMARY: total=1; passed=0; skipped=0; failed=1; user=0.2s; system=0.4s; maxrss=13512
FAIL: flatpak/test-prune.sh.test (Child process exited with code 1)

Traceback (most recent call last):
  File "/nix/store/pnfqk9c4w65jwyp0fcskawp404r2lvim-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1304, in <module>
    driver.run_tests()
  File "/nix/store/pnfqk9c4w65jwyp0fcskawp404r2lvim-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1179, in run_tests
    self.test_script()
  File "/nix/store/pnfqk9c4w65jwyp0fcskawp404r2lvim-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1175, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 2, in <module>
  File "/nix/store/pnfqk9c4w65jwyp0fcskawp404r2lvim-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 615, in succeed
    raise Exception(
Exception: command `gnome-desktop-testing-runner --timeout 3600 flatpak/test-prune.sh.test -d '/nix/store/03k47ik1c2g4j5d7yqyhhq2jgl9zyw5p-flatpak-1.12.2-installedTests/share' 2>&1` failed (exit code 2)
clean up
kill machine (pid 8)
(0.00 seconds)
builder for '/nix/store/bnk74097nv11kgh6g3x40wsi2fgg0wq9-vm-test-run-flatpak-1.12.2.drv' failed with exit code 1
error: build of '/nix/store/bnk74097nv11kgh6g3x40wsi2fgg0wq9-vm-test-run-flatpak-1.12.2.drv' failed
```
I feel like I am out of my depth here, without any experience with the flatpak codebase.
