From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] miriway: init at unstable-2022-12-18
Date: Fri, 03 Feb 2023 21:15:10 +0000
Message-ID: <212199.c1416410196@nixpkgs.nixlore.dev>
In-Reply-To: <212199@nixpkgs.nixlore.dev>
References: <212199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212199#issuecomment-1416410196
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry about all the pushes.

I have a NixOS test now that WorksForMe:tm: on my x86_64-linux machine and on x86_64-linux CI, but aarch64-linux CI seems to struggle with it.

  Opening the first Wayland-native terminal via the window manager's keybind is consistently not happening. In the logs I see that the keybind was fired, but I don't see the startup logs of the terminal itself, and it times out waiting for the OCR to see the terminal's prompt.
```
(finished: sending monitor command: sendkey ctrl-alt-t, in 0.00 seconds)
machine: waiting for alice@machine to appear on screen
# ...
error: building of '/nix/store/48njg2m0gkydd3phfh339a333vljhg8n-vm-test-run-miriway.drv!out' from .drv file timed out after 3600 seconds
```
  I've made it so it opens the terminal on startup, in case it was trying to fire the keybind before Miriway can process it. That works, and it tries to run a first test command to check the Wayland environment. The command should generate a file with the logs, but it looks like it's stuck waiting for that file now.
```
(finished: waiting for alice@machine to appear on screen, in 12.93 seconds)
machine: sending keys 'test-wayland
'
# ...
(finished: sending keys 'test-wayland
', in 0.13 seconds)
machine: waiting for file '/tmp/test-wayland-exit-ok'
# ...
cleanup
kill machine (pid 8)
machine # qemu-system-aarch64: terminating on signal 15 from pid 6 (/nix/store/il2zyns5nlpi53sczvgg3mdpkm5z524z-python3-3.10.9/bin/python3.10)
(finished: cleanup, in 0.05 seconds)
Traceback (most recent call last):
  File "/nix/store/vigv5wxf1y4qkclwg1hrjivl7br0w5hs-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/vigv5wxf1y4qkclwg1hrjivl7br0w5hs-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/__init__.py", line 112, in main
    driver.run_tests()
  File "/nix/store/vigv5wxf1y4qkclwg1hrjivl7br0w5hs-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 142, in run_tests
    self.test_script()
  File "/nix/store/vigv5wxf1y4qkclwg1hrjivl7br0w5hs-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 138, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 14, in <module>
  File "/nix/store/vigv5wxf1y4qkclwg1hrjivl7br0w5hs-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 700, in wait_for_file
    retry(check_file)
  File "/nix/store/vigv5wxf1y4qkclwg1hrjivl7br0w5hs-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 131, in retry
    raise Exception(f"action timed out after {timeout} seconds")
Exception: action timed out after 900 seconds
```
  It looks like it fails to receive the keyboard inputs in general? On x86_64-linux I see that Mir is recognising & registering new evdev input devices when the first keyboard inputs are sent. I checked that it is indeed connected to the inputs getting sent and not a timing thing by making it sleep 2, 3, 5 seconds before sending the keybind.
On aarch64-linux CI, no such output is sent. Maybe this is a problem with how the VM inputs are configured? In which case I don't think I'm NixOS test / VM savvy enough to know how to address this.
```
machine # [   22.696751] xsession[870]: [2023-02-03 19:14:40.580481] <information> evdev-input: Added /dev/input/event1: QEMU USB Tablet
machine # [   22.698601] xsession[870]: [2023-02-03 19:14:40.580709] <information> evdev-input: Added /dev/input/event3
machine # [   22.709933] xsession[870]: [2023-02-03 19:14:40.597750] <information> evdev-input: Added /dev/input/event0
machine # [   22.723355] xsession[870]: [2023-02-03 19:14:40.611172] <information> evdev-input: Added /dev/input/event5
machine # [   22.724655] xsession[870]: [2023-02-03 19:14:40.612472] <information> evdev-input: Added /dev/input/event4
```
I'll check if I can replicate this on my aarch64-linux hardware and try to debug & fix it there, though I'm not sure *how* exactly :sweat:.
