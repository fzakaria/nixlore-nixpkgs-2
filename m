From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Wed, 04 Oct 2023 12:28:50 +0000
Message-ID: <247766.c1746777461@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#issuecomment-1746777461
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~.... and nixosTests.sway fails.~~ This is likely caused by some (I-forgot-what) uncommitted changes

(also did a force push to drop a useless change).
```
machine: must succeed: sway --version
machine # [    8.687331] login[943]: pam_unix(login:session): session closed for user alice
machine # [    8.691568] systemd-logind[712]: Session 5 logged out. Waiting for processes to exit.
machine # [    8.697272] systemd[1]: getty@tty1.service: Deactivated successfully.
machine # [    8.701173] systemd[1]: session-5.scope: Deactivated successfully.
machine # [    8.701905] systemd[1]: getty@tty1.service: Scheduled restart job, restart counter is at 4.
machine # [    8.707397] systemd[1]: Stopped Getty on tty1.
machine # [    8.710417] systemd[1]: Started Getty on tty1.
machine # [    8.711756] systemd-logind[712]: Removed session 5.
machine # [    8.738754] login[954]: pam_unix(login:session): session opened for user alice(uid=1000) by LOGIN(uid=0)
machine # [    8.748698] systemd-logind[712]: New session 6 of user alice.
machine # [    8.749459] systemd[1]: Started Session 6 of User alice.
machine: output: 
cleanup
kill machine (pid 8)
machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/lx8vhp4fxclp494svlfis3sb2g8z4l9h-python3-3.10.12/bin/python3.10)
(finished: cleanup, in 0.04 seconds)
Traceback (most recent call last):
  File "/nix/store/82mzfyq3isa8yg67lvjgjix914dxjkdr-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/82mzfyq3isa8yg67lvjgjix914dxjkdr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/__init__.py", line 118, in main
    driver.run_tests()
  File "/nix/store/82mzfyq3isa8yg67lvjgjix914dxjkdr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 147, in run_tests
    self.test_script()
  File "/nix/store/82mzfyq3isa8yg67lvjgjix914dxjkdr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 143, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 52, in <module>
  File "/nix/store/82mzfyq3isa8yg67lvjgjix914dxjkdr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 665, in succeed
    raise Exception(f"command `{command}` failed (exit code {status})")
Exception: command `sway --version` failed (exit code 127)
kill vlan (pid 7)
error: builder for '/nix/store/4k56sqz8m7yzg51bv2sjxy0mn078b047-vm-test-run-sway.drv' failed with exit code 1;
```
