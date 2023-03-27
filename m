From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixosTest`: How to get `stdout`/`stderr` as they come during a `execute` or `succeed`?
Date: Mon, 27 Mar 2023 10:34:33 +0000
Message-ID: <219352.c1484905024@nixpkgs.nixlore.dev>
In-Reply-To: <219352@nixpkgs.nixlore.dev>
References: <219352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219352#issuecomment-1484905024
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have a method or parameter that doesn't print a python stack trace when the test suite fails. For example, all of these lines are useless:
```
api: output: 
cleanup
kill machine (pid 8)
agent # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/bin/python3.10)
kill machine (pid 19)
api # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/iw1vmh509hcbby8dbpsaanbri4zsq7dj-python3-3.10.10/bin/python3.10)
(finished: cleanup, in 0.05 seconds)
Traceback (most recent call last):
  File "/nix/store/vk10lxyq8b9c2hhv9wflqcmvc5g5z9sr-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/vk10lxyq8b9c2hhv9wflqcmvc5g5z9sr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/__init__.py", line 112, in main
    driver.run_tests()
  File "/nix/store/vk10lxyq8b9c2hhv9wflqcmvc5g5z9sr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 142, in run_tests
    self.test_script()
  File "/nix/store/vk10lxyq8b9c2hhv9wflqcmvc5g5z9sr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 138, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 11, in <module>
  File "/nix/store/vk10lxyq8b9c2hhv9wflqcmvc5g5z9sr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 602, in succeed
    raise Exception(f"command `{command}` failed (exit code {status})")
Exception: command `(cd /nix/store/wcixwqqbcb5098cvx5hqizkznp3v8a8j-testdata && hercules-ci-agent-test  >/dev/console 2>/dev/console)` failed (exit code 1)
kill vlan (pid 7)
builder for '/nix/store/0q1dnycvc4kwfyig0cc2irlz8c4b9pm1-vm-test-run-agent-test.drv' failed with exit code 1;
last 10 log lines:
>     driver.run_tests()
>   File "/nix/store/vk10lxyq8b9c2hhv9wflqcmvc5g5z9sr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 142, in run_tests
>     self.test_script()
>   File "/nix/store/vk10lxyq8b9c2hhv9wflqcmvc5g5z9sr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 138, in test_script
>     exec(self.tests, symbols, None)
>   File "<string>", line 11, in <module>
>   File "/nix/store/vk10lxyq8b9c2hhv9wflqcmvc5g5z9sr-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 602, in succeed
>     raise Exception(f"command `{command}` failed (exit code {status})")
> Exception: command `(cd /nix/store/wcixwqqbcb5098cvx5hqizkznp3v8a8j-testdata && hercules-ci-agent-test  >/dev/console 2>/dev/console)` failed (exit code 1)
> kill vlan (pid 7)
For full logs, run 'nix log /nix/store/0q1dnycvc4kwfyig0cc2irlz8c4b9pm1-vm-test-run-agent-test.drv'.
```
