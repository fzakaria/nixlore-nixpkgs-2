From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zram-generator: init at 1.1.2
Date: Mon, 30 Jan 2023 20:18:54 +0000
Message-ID: <210190.rc1091099876@nixpkgs.nixlore.dev>
In-Reply-To: <210190.patch.0cfc7e63a648@nixpkgs.nixlore.dev>
References: <210190@nixpkgs.nixlore.dev> <210190.patch.0cfc7e63a648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210190#discussion_r1091099876
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/zram-generator.nix b/nixos/tests/zram-generator.nix
> @@ -0,0 +1,17 @@
> [...]
> +    environment.etc."systemd/zram-generator.conf".text = ''
> +      [zram0]
> +      zram-size = ram / 2
> +    '';
> +    systemd.packages = [ pkgs.zram-generator ];
> +  };
> +
> +  testScript = ''

The test fails for me:
```
(finished: cleanup, in 0.13 seconds)
Traceback (most recent call last):
  File "/nix/store/gyqlgr5ab1zggk714764b6iiy1dzxf5j-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/gyqlgr5ab1zggk714764b6iiy1dzxf5j-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/__init__.py", line 112, in main
    driver.run_tests()
  File "/nix/store/gyqlgr5ab1zggk714764b6iiy1dzxf5j-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 142, in run_tests
    self.test_script()
  File "/nix/store/gyqlgr5ab1zggk714764b6iiy1dzxf5j-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/driver.py", line 138, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 1, in <module>
  File "/nix/store/gyqlgr5ab1zggk714764b6iiy1dzxf5j-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 458, in wait_for_unit
    retry(check_active, timeout)
  File "/nix/store/gyqlgr5ab1zggk714764b6iiy1dzxf5j-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 126, in retry
    if fn(False):
  File "/nix/store/gyqlgr5ab1zggk714764b6iiy1dzxf5j-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 441, in check_active
    raise Exception(f'unit "{unit}" reached state "{state}"')
Exception: unit "systemd-zram-setup@zram0.service" reached state "failed"
kill vlan (pid 7)
error: builder for '/nix/store/b5528s695mp1d930gw5laxzw1lwh4n58-vm-test-run-zram-generator.drv' failed with exit code 1;
       last 10 log lines:
       >     exec(self.tests, symbols, None)
       >   File "<string>", line 1, in <module>
       >   File "/nix/store/gyqlgr5ab1zggk714764b6iiy1dzxf5j-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 458, in wait_for_unit
       >     retry(check_active, timeout)
       >   File "/nix/store/gyqlgr5ab1zggk714764b6iiy1dzxf5j-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 126, in retry
       >     if fn(False):
       >   File "/nix/store/gyqlgr5ab1zggk714764b6iiy1dzxf5j-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 441, in check_active
       >     raise Exception(f'unit "{unit}" reached state "{state}"')
       > Exception: unit "systemd-zram-setup@zram0.service" reached state "failed"
       > kill vlan (pid 7)
       For full logs, run 'nix log /nix/store/b5528s695mp1d930gw5laxzw1lwh4n58-vm-test-run-zram-generator.drv'.
```
