From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: add networking.interfaces.<name>.ipv[46].routes.type
Date: Thu, 02 Jun 2022 17:41:34 +0000
Message-ID: <175743.c1145131506@nixpkgs.nixlore.dev>
In-Reply-To: <175743@nixpkgs.nixlore.dev>
References: <175743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175743#issuecomment-1145131506
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

networkd test fails:
```
(finished: waiting for unit network.target, in 15.25 seconds)
client: must succeed: ip -4 route list table local | grep 'local 192.168.1.127'
client # [   14.479496] ppdev: user-space parallel port driver
client: output: 
cleanup
kill machine (pid 8)
client # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/vzqny68wq33dcg4hkdala51n5vqhpnwc-python3-3.9.12/bin/python3.9)
(finished: cleanup, in 0.08 seconds)
Traceback (most recent call last):
  File "/nix/store/hxkw9fj8l3ipraz0q8gkfalv35a6vh4v-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/hxkw9fj8l3ipraz0q8gkfalv35a6vh4v-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/__init__.py", line 114, in main
    driver.run_tests()
  File "/nix/store/hxkw9fj8l3ipraz0q8gkfalv35a6vh4v-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/driver.py", line 146, in run_tests
    self.test_script()
  File "/nix/store/hxkw9fj8l3ipraz0q8gkfalv35a6vh4v-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/driver.py", line 142, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 3, in <module>
  File "/nix/store/hxkw9fj8l3ipraz0q8gkfalv35a6vh4v-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/machine.py", line 598, in succeed
    raise Exception(
Exception: command `ip -4 route list table local | grep 'local 192.168.1.127'` failed (exit code 1)
kill vlan (pid 7)
error: builder for '/nix/store/cr0y2ashbhhqaj8nwcnl1dq9llq2dnlc-vm-test-run-RouteType-Networking-Networkd.drv' failed with exit code 1;
```
