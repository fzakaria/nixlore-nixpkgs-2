From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Switch to default systemd-nspawn behaviour
Date: Fri, 04 Feb 2022 12:19:45 +0000
Message-ID: <157278.c1029937389@nixpkgs.nixlore.dev>
In-Reply-To: <157278@nixpkgs.nixlore.dev>
References: <157278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157278#issuecomment-1029937389
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where did that VM test code from https://github.com/ck3d/nixpkgs/blob/db9b5f5525225acf20f0f030e95532d192b3baac/nixos/tests/systemd-machinectl.nix go? And does it still succeed after this PR?

I tried to migrate it to python syntax, and address some of the deprecation warnings:
```
import ./make-test-python.nix (let

  container = { ... }: {
    boot.isContainer = true;

    # use networkd to obtain systemd network setup
    networking.useNetworkd = true;
    networking.useDHCP = false;
    services.resolved.enable = false;

    # systemd-nspawn expects /sbin/init
    boot.loader.initScript.enable = true;

    imports = [ ../modules/profiles/minimal.nix ];
  };

  containerSystem = (import ../lib/eval-config.nix {
    modules = [ container ];
  }).config.system.build.toplevel;

  containerName = "container";
  containerRoot = "/var/lib/machines/${containerName}";

in {
  name = "systemd-machinectl";

  machine = { lib, ... }: {
    # use networkd to obtain systemd network setup
    networking.useNetworkd = true;
    networking.useDHCP = false;
    services.resolved.enable = false;

    # open DHCP server on interface to container
    networking.firewall.trustedInterfaces = [ "ve-+" ];

    # do not try to access cache.nixos.org
    nix.binaryCaches = lib.mkForce [];

    virtualisation.pathsInNixDB = [ containerSystem ];
  };

  testScript = ''
    start_all()
    machine.wait_for_unit("default.target");
    machine.succeed("mkdir -p ${containerRoot}");
    machine.succeed("chmod o+rx /var/lib/machines");
    machine.succeed("nixos-install --root ${containerRoot} --system ${containerSystem} --no-channel-copy --no-root-passwd --no-bootloader");
    machine.succeed("machinectl start ${containerName}");
    machine.wait_until_succeeds("systemctl -M ${containerName} is-active default.target");
    machine.succeed("ping -n -c 1 ${containerName}");
    machine.succeed("test `stat ${containerRoot}/var/empty -c %u%g` != 00");
    machine.succeed("machinectl stop ${containerName}");
  '';
})
```
This now fails with the following message:
```
(finished: must succeed: nixos-install --root /var/lib/machines/container --system /nix/store/jz09hx6q75xi1k2izgdpaas8pfrspmlm-nixos-system-nixos-22.05pre-git --no-channel-copy --no-root-passwd --no-bootloader, in 41.65 seconds)
machine: must succeed: machinectl start container
machine # [   60.008570] dbus-daemon[738]: [system] Activating via systemd: service name='org.freedesktop.machine1' unit='dbus-org.freedesktop.machine1.service' requested by ':1.3' (uid=0 pid=1331 comm="machinectl start container " label="kernel")
machine # [   60.014839] systemd[1]: Created slice Virtual Machine and Container Slice.
machine # [   60.016049] systemd[1]: Starting Virtual Machine and Container Registration Service...
machine # [   60.043571] dbus-daemon[738]: [system] Successfully activated service 'org.freedesktop.machine1'
machine # [   60.044626] systemd[1]: Started Virtual Machine and Container Registration Service.
machine # [   60.053391] systemd[1]: Starting Load Kernel Module dm-mod...
machine # [   60.053795] systemd[1]: Starting Load Kernel Module loop...
machine # [   60.055602] systemd[1]: Starting Load Kernel Module tun...
machine # [   60.086769] systemd[1]: modprobe@loop.service: Deactivated successfully.
machine # [   60.087220] systemd[1]: Finished Load Kernel Module loop.
machine # [   60.088556] systemd[1]: modprobe@dm-mod.service: Deactivated successfully.
machine # [   60.089010] systemd[1]: Finished Load Kernel Module dm-mod.
machine # [   60.101021] systemd[1]: modprobe@tun.service: Deactivated successfully.
machine # [   60.102388] systemd[1]: Finished Load Kernel Module tun.
machine # [   60.103602] systemd[1]: Starting Container container...
machine # [   60.117674] systemd-nspawn[1338]: Directory /var/lib/machines/container doesn't look like an OS root directory (os-release file is missing). Refusing.
machine # Job for systemd-nspawn@container.service failed because the control process exited with error code.
machine # See "systemctl status systemd-nspawn@container.service" and "journalctl -xeu systemd-nspawn@container.service" for details.
machine # [   60.125221] systemd[1]: systemd-nspawn@container.service: Main process exited, code=exited, status=1/FAILURE
machine # [   60.128342] systemd[1]: systemd-nspawn@container.service: Failed with result 'exit-code'.
machine # [   60.130824] systemd[1]: Failed to start Container container.
machine: output:
cleanup
kill machine (pid 8)
machine # qemu-system-x86_64: terminating on signal 15 from pid 6 (/nix/store/i6vabb4div9iy6lsl642d86k1q8riasn-python3-3.9.9/bin/python3.9)
(finished: cleanup, in 0.01 seconds)
Traceback (most recent call last):
  File "/nix/store/6iszr1iplr2yizc9nr02rg48yh64axla-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/6iszr1iplr2yizc9nr02rg48yh64axla-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/__init__.py", line 114, in main
    driver.run_tests()
  File "/nix/store/6iszr1iplr2yizc9nr02rg48yh64axla-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/driver.py", line 145, in run_tests
    self.test_script()
  File "/nix/store/6iszr1iplr2yizc9nr02rg48yh64axla-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/driver.py", line 141, in test_script
    exec(self.tests, symbols, None)
  File "<string>", line 6, in <module>
  File "/nix/store/6iszr1iplr2yizc9nr02rg48yh64axla-nixos-test-driver-1.1/lib/python3.9/site-packages/test_driver/machine.py", line 562, in succeed
    raise Exception(
Exception: command `machinectl start container` failed (exit code 1)
```
We should have a test to ensure this works, and keeps working.
