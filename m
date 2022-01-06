From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sd-image-riscv64-qemu: init
Date: Thu, 06 Jan 2022 11:30:31 +0000
Message-ID: <125451.rc779483366@nixpkgs.nixlore.dev>
In-Reply-To: <125451.patch.048cb042d61d@nixpkgs.nixlore.dev>
References: <125451@nixpkgs.nixlore.dev> <125451.patch.048cb042d61d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125451#discussion_r779483366
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
> @@ -110,4 +120,29 @@ in {
> [...]
> +        # Create a mutable linked image backed by the read-only SD image
> +        if os.system("qemu-img create -f qcow2 -F raw -b ${sdImage} ${mutableImage}") != 0:
> +            raise RuntimeError("Could not create mutable linked image")
> +
> +        machine = create_machine(${machineConfig})
> +        machine.start()
> +        machine.wait_for_unit("multi-user.target")
> +        machine.succeed("nix verify -r --no-trust /run/current-system")

Rebasing against current master fails `nixos/tests/boot.nix` with:
```
machine: must succeed: nix verify -r --no-trust /run/current-system
machine # warning: 'verify' is a deprecated alias for 'store verify'
machine # error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override
machine # [   75.166282] systemd-udevd[437]: vtcon0: Process '/nix/store/n7shnc1xmriya9djkcvzibw9f6paahxy-systemd-249.5/lib/systemd/systemd-vconsole-setup' failed with exit code 1.
machine: output:
cleanup
(finished: cleanup, in 0.00 seconds)
Traceback (most recent call last):
  File "/nix/store/v9szyrmzmni1binfiv9fjs3rsbd0x77r-nixos-test-driver-1.0/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/v9szyrmzmni1binfiv9fjs3rsbd0x77r-nixos-test-driver-1.0/lib/python3.9/site-packages/test_driver/__init__.py", line 86, in main
    driver.run_tests()
  File "/nix/store/v9szyrmzmni1binfiv9fjs3rsbd0x77r-nixos-test-driver-1.0/lib/python3.9/site-packages/test_driver/driver.py", line 115, in run_tests
    self.test_script()
  File "/nix/store/v9szyrmzmni1binfiv9fjs3rsbd0x77r-nixos-test-driver-1.0/lib/python3.9/site-packages/test_driver/driver.py", line 111, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 15, in <module>
  File "/nix/store/v9szyrmzmni1binfiv9fjs3rsbd0x77r-nixos-test-driver-1.0/lib/python3.9/site-packages/test_driver/machine.py", line 554, in succeed
    raise Exception(
Exception: command `nix verify -r --no-trust /run/current-system` failed (exit code 1)
```
