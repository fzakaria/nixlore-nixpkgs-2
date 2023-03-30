From: "mattchrist" <mattchrist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.9-0 -> 1.2.11-0
Date: Thu, 30 Mar 2023 12:46:54 +0000
Message-ID: <223825.c1490242202@nixpkgs.nixlore.dev>
In-Reply-To: <223825@nixpkgs.nixlore.dev>
References: <223825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223825#issuecomment-1490242202
X-GitHub-Login: mattchrist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the NixOS tests for brscan5 are failing.
```
> nix-build -A nixosTests.brscan5
...
(finished: must succeed: strace scanimage -L 2>&1, in 7.78 seconds)
cleanup
kill machine (pid 8)
machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/syz2y6j53y5hpzbs7l0965zwxshi8iyl-python3-3.10.10/bin/python3.10)
(finished: cleanup, in 0.03 seconds)
Traceback (most recent call last):
  File "/nix/store/0bwlfiaggnhav6n93jwcqxm76h9ipi08-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/0bwlfiaggnhav6n93jwcqxm76h9ipi08-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/__init__.py", line 112, in main
    driver.run_tests()
  File "/nix/store/0bwlfiaggnhav6n93jwcqxm76h9ipi08-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 142, in run_tests
    self.test_script()
  File "/nix/store/0bwlfiaggnhav6n93jwcqxm76h9ipi08-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 138, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 5, in <module>
AssertionError
kill vlan (pid 7)
error: builder for '/nix/store/4wlj6pmqnvzsa8gg262s6pg8b3g4477n-vm-test-run-brscan5.drv' failed with exit code 1;
...
```
