From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/mtp: init
Date: Wed, 29 Dec 2021 11:12:39 +0000
Message-ID: <146084.c1002542262@nixpkgs.nixlore.dev>
In-Reply-To: <146084@nixpkgs.nixlore.dev>
References: <146084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146084#issuecomment-1002542262
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to run the test but seems to fail, is this expected? Error message is `gio: gphoto2://[usb:001,002]/: volume doesn’t implement mount`
```
$ git checkout add-mtp-test
$ nix-build nixos/tests/mtp.nix
[...]
(finished: waiting for unit multi-user.target, in 15.85 seconds)
client # [   15.060221] dhcpcd[851]: eth0: adding route to fec0::/64
client # [   15.062143] dhcpcd[851]: eth0: adding default route via fe80::2
client: waiting for unit dbus.service
client # [   15.071683] dhcpcd[602]: forked to background, child pid 851
client # [   15.183914] login[788]: pam_unix(login:session): session opened for user root(uid=0) by LOGIN(uid=0)
client # [   15.301979] systemd-udevd[588]: vtcon1: Process '/nix/store/aqwqh3drn9bf6qrs70wiyrxaawh1wcnz-systemd-249.5/lib/systemd/systemd-vconsole-setup' failed with exit code 1.
client # [   15.309635] systemd-udevd[589]: vtcon0: Process '/nix/store/aqwqh3drn9bf6qrs70wiyrxaawh1wcnz-systemd-249.5/lib/systemd/systemd-vconsole-setup' failed with exit code 1.
client # [   15.329139] systemd-logind[640]: New session 1 of user root.
(finished: waiting for unit dbus.service, in 0.28 seconds)
client: must succeed: /nix/store/nvypzic9qkh8jnc7lln5ycvhgxnq7b82-gvfsTest.sh >&2
client # [   15.349808] systemd[1]: Created slice Slice /user/0.
client # [   15.380325] systemd[1]: Starting User Runtime Directory /run/user/0...
client # [   15.480431] systemd[1]: Finished User Runtime Directory /run/user/0.
client # [   15.494112] systemd[1]: Starting User Manager for UID 0...
client # [   15.529943] systemd[882]: pam_unix(systemd-user:session): session opened for user root(uid=0) by (uid=0)
client # gio: gphoto2://[usb:001,002]/: volume doesn’t implement mount
client: output: 
cleanup
kill machine (pid 8)
client # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/k0z9n599k02hab8qjjp3ljw065iwjcvg-python3-3.9.6/bin/python3.9)
(finished: cleanup, in 0.07 seconds)
Traceback (most recent call last):
  File "/nix/store/ldzp01cfbjvx560ffc7gvkss41yqrk9p-nixos-test-driver-1.0/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/ldzp01cfbjvx560ffc7gvkss41yqrk9p-nixos-test-driver-1.0/lib/python3.9/site-packages/test_driver/__init__.py", line 86, in main
    driver.run_tests()
  File "/nix/store/ldzp01cfbjvx560ffc7gvkss41yqrk9p-nixos-test-driver-1.0/lib/python3.9/site-packages/test_driver/driver.py", line 115, in run_tests
    self.test_script()
  File "/nix/store/ldzp01cfbjvx560ffc7gvkss41yqrk9p-nixos-test-driver-1.0/lib/python3.9/site-packages/test_driver/driver.py", line 111, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 4, in <module>
  File "/nix/store/ldzp01cfbjvx560ffc7gvkss41yqrk9p-nixos-test-driver-1.0/lib/python3.9/site-packages/test_driver/machine.py", line 554, in succeed
    raise Exception(
Exception: command `/nix/store/nvypzic9qkh8jnc7lln5ycvhgxnq7b82-gvfsTest.sh >&2` failed (exit code 2)
kill vlan (pid 7)
error: builder for '/nix/store/68zpn4ykvnnm0hqjyfvsk0wh4szymagf-vm-test-run-mtp.drv' failed with exit code 1;
       last 10 log lines:
       >     driver.run_tests()
       >   File "/nix/store/ldzp01cfbjvx560ffc7gvkss41yqrk9p-nixos-test-driver-1.0/lib/python3.9/site-packages/test_driver/driver.py", line 115, in run_tests
       >     self.test_script()
       >   File "/nix/store/ldzp01cfbjvx560ffc7gvkss41yqrk9p-nixos-test-driver-1.0/lib/python3.9/site-packages/test_driver/driver.py", line 111, in test_script
       >     exec(self.tests, symbols, None)
       >   File "<string>", line 4, in <module>
       >   File "/nix/store/ldzp01cfbjvx560ffc7gvkss41yqrk9p-nixos-test-driver-1.0/lib/python3.9/site-packages/test_driver/machine.py", line 554, in succeed
       >     raise Exception(
       > Exception: command `/nix/store/nvypzic9qkh8jnc7lln5ycvhgxnq7b82-gvfsTest.sh >&2` failed (exit code 2)
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/68zpn4ykvnnm0hqjyfvsk0wh4szymagf-vm-test-run-mtp.drv'.
```
