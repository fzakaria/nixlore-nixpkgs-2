From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixosTests.keymap.qwertz fails on aarch64-linux
Date: Sat, 27 Nov 2021 20:17:17 +0000
Message-ID: <147294.c980795345@nixpkgs.nixlore.dev>
In-Reply-To: <147294@nixpkgs.nixlore.dev>
References: <147294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147294#issuecomment-980795345
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm thinking this is a race condition with sending keys too fast, maybe made worse when a builder is under high load. Something like this perhaps?
>
> ```diff
> diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
> index 643446f313e..adacca47abe 100755
> --- a/nixos/lib/test-driver/test-driver.py
> +++ b/nixos/lib/test-driver/test-driver.py
> @@ -904,6 +904,7 @@ class Machine:
>      def send_key(self, key: str) -> None:
>          key = CHAR_TO_KEY.get(key, key)
>          self.send_monitor_command("sendkey {}".format(key))
> +        time.sleep(0.01)
> 
>      def start(self) -> None:
>          if self.booted:
> ```
EDIT: it takes way too long to run the test without kvm so i didn't
i'll run the test with and without that. and with `stress` running to mimic high load

`nix build ".#nixosTests.keymap.qwertz" --system aarch64-linux`

i had to apply this patch to run the test vm because kvm was failing but its very very slow now
```diff
diff --git a/nixos/lib/qemu-common.nix b/nixos/lib/qemu-common.nix
index 1a1f7531feb..26584bc0f54 100644
--- a/nixos/lib/qemu-common.nix
+++ b/nixos/lib/qemu-common.nix
@@ -24,7 +24,7 @@ rec {
   qemuBinary = qemuPkg: {
     x86_64-linux = "${qemuPkg}/bin/qemu-kvm -cpu max";
     armv7l-linux = "${qemuPkg}/bin/qemu-system-arm -enable-kvm -machine virt -cpu host";
-    aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64 -enable-kvm -machine virt,gic-version=host -cpu host";
+    aarch64-linux = "${qemuPkg}/bin/qemu-system-aarch64  -machine virt, -cpu max";
     powerpc64le-linux = "${qemuPkg}/bin/qemu-system-ppc64 -machine powernv";
     powerpc64-linux = "${qemuPkg}/bin/qemu-system-ppc64 -machine powernv";
     x86_64-darwin = "${qemuPkg}/bin/qemu-kvm -cpu max";
```
```
vm-test-run-keymap-qwertz> Machine state will be reset. To keep it, pass --keep-vm-state
vm-test-run-keymap-qwertz> start all VLans
vm-test-run-keymap-qwertz> start vlan
vm-test-run-keymap-qwertz> running vlan (pid 14)
vm-test-run-keymap-qwertz> (0.03 seconds)
vm-test-run-keymap-qwertz> run the VM test script
vm-test-run-keymap-qwertz> additionally exposed symbols:
vm-test-run-keymap-qwertz>     machine,
vm-test-run-keymap-qwertz>     vlan1,
vm-test-run-keymap-qwertz>     start_all, test_script, machines, vlans, driver, log, os, create_machine, subtest, run_tests, join_all, retry, serial_stdout_off, serial_stdout_on, Machine
vm-test-run-keymap-qwertz> machine: waiting for the X11 server
vm-test-run-keymap-qwertz> machine: waiting for the VM to finish booting
vm-test-run-keymap-qwertz> machine: starting vm
vm-test-run-keymap-qwertz> machine # Formatting '/build/vm-state-machine/machine.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=1073741824 lazy_refcounts=off refcount_bits=16
vm-test-run-keymap-qwertz> machine # kvm version too old
vm-test-run-keymap-qwertz> machine # qemu-system-aarch64: failed to initialize kvm: Function not implemented
vm-test-run-keymap-qwertz> machine: QEMU running (pid 17)
vm-test-run-keymap-qwertz> machine: connected to guest root shell
vm-test-run-keymap-qwertz> machine: (connecting took 0.00 seconds)
vm-test-run-keymap-qwertz> (0.54 seconds)
vm-test-run-keymap-qwertz> cleanup
vm-test-run-keymap-qwertz> kill machine (pid 17)
vm-test-run-keymap-qwertz> (0.00 seconds)
vm-test-run-keymap-qwertz> Traceback (most recent call last):
vm-test-run-keymap-qwertz>   File "/nix/store/kzvmq57993jb0hyx5zn29c623bk7x3hd-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1336, in <module>
vm-test-run-keymap-qwertz>     driver.run_tests()
vm-test-run-keymap-qwertz>   File "/nix/store/kzvmq57993jb0hyx5zn29c623bk7x3hd-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1212, in run_tests
vm-test-run-keymap-qwertz>     self.test_script()
vm-test-run-keymap-qwertz>   File "/nix/store/kzvmq57993jb0hyx5zn29c623bk7x3hd-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 1208, in test_script
vm-test-run-keymap-qwertz>     exec(self.tests, symbols, None)
vm-test-run-keymap-qwertz>   File "<string>", line 49, in <module>
vm-test-run-keymap-qwertz>   File "/nix/store/kzvmq57993jb0hyx5zn29c623bk7x3hd-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 997, in wait_for_x
vm-test-run-keymap-qwertz>     retry(check_x)
vm-test-run-keymap-qwertz>   File "/nix/store/kzvmq57993jb0hyx5zn29c623bk7x3hd-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 192, in retry
vm-test-run-keymap-qwertz>     if fn(False):
vm-test-run-keymap-qwertz>   File "/nix/store/kzvmq57993jb0hyx5zn29c623bk7x3hd-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 990, in check_x
vm-test-run-keymap-qwertz>     status, _ = self.execute(cmd)
vm-test-run-keymap-qwertz>   File "/nix/store/kzvmq57993jb0hyx5zn29c623bk7x3hd-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 605, in execute
vm-test-run-keymap-qwertz>     self.shell.send(out_command.encode())
vm-test-run-keymap-qwertz> BrokenPipeError: [Errno 32] Broken pipe
```
