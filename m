From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.hibernate: Shut down the machine when finished
Date: Tue, 26 Oct 2021 23:46:36 +0000
Message-ID: <143048.c952415833@nixpkgs.nixlore.dev>
In-Reply-To: <143048@nixpkgs.nixlore.dev>
References: <143048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143048#issuecomment-952415833
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the installer test change because it doesn’t seem to work, e.g. on `installer.grub1`:
```
machine: must succeed: udevadm settle
machine # [   11.981185] systemd[1]: Started User Login Management.
machine # [   11.981776] dbus-daemon[908]: [system] Successfully activated service 'org.freedesktop.systemd1'
(0.04 seconds)
machine: must succeed: mkswap /dev/disk/by-id/scsi-0QEMU_QEMU_HARDDISK_drive1-part1 -L swap
machine # mkswap: cannot open /dev/disk/by-id/scsi-0QEMU_QEMU_HARDDISK_drive1-part1: No such file or directory
machine: output:
cleanup
kill machine (pid 8)
machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/bin/python3)
(0.02 seconds)
Traceback (most recent call last):
  File "/nix/store/4q2aprlydycjgx1x7aw77x6p7lm0raqf-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1318, in <module>
    driver.run_tests()
  File "/nix/store/4q2aprlydycjgx1x7aw77x6p7lm0raqf-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1194, in run_tests
    self.test_script()
  File "/nix/store/4q2aprlydycjgx1x7aw77x6p7lm0raqf-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1190, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 31, in <module>
  File "/nix/store/4q2aprlydycjgx1x7aw77x6p7lm0raqf-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 624, in succeed
    raise Exception(
Exception: command `mkswap /dev/disk/by-id/scsi-0QEMU_QEMU_HARDDISK_drive1-part1 -L swap` failed (exit code 1)
```
