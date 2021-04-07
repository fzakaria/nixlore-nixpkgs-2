From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-lnd-exporter: unstable-2020-12-04 -> unstable-2021-03-26, fix test
Date: Wed, 07 Apr 2021 15:22:26 +0000
Message-ID: <118630.c815003473@nixpkgs.nixlore.dev>
In-Reply-To: <118630@nixpkgs.nixlore.dev>
References: <118630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118630#issuecomment-815003473
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It should be possible to run just the `prometheus-lnd-exporter` test by `nix-build -A lnd prometheus-exporters.nix` or `nix-build -A nixosTests.prometheus-exporters.lnd`.

Here's what I just tried re-running now (via ``nix-review``):
```
[nix-shell:~/.cache/nixpkgs-review/pr-118630-1]$ nix-build -A lnd ./nixpkgs/nixos/tests/prometheus-exporters.nix 
this derivation will be built:
  /nix/store/mhfwvz0cza8gpqli1wqh78jmkvk50100-vm-test-run-prometheus-lnd-exporter.drv
building '/nix/store/mhfwvz0cza8gpqli1wqh78jmkvk50100-vm-test-run-prometheus-lnd-exporter.drv'...
starting VDE switch for network 1
starting VDE switch for network 1
running the VM test script
running the VM test script
lnd: starting vm
lnd: starting vm
lnd # Formatting '/build/vm-state-lnd/lnd.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=536870912 lazy_refcounts=off refcount_bits=16
lnd # Formatting '/build/vm-state-lnd/lnd.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=536870912 lazy_refcounts=off refcount_bits=16
lnd # Could not access KVM kernel module: Permission denied
lnd # Could not access KVM kernel module: Permission denied
lnd # qemu-system-x86_64: failed to initialize kvm: Permission denied
lnd # qemu-system-x86_64: failed to initialize kvm: Permission denied
lnd: QEMU running (pid 7)
lnd: QEMU running (pid 7)
lnd: waiting for the VM to finish booting
lnd: waiting for the VM to finish booting
lnd: connected to guest root shell
lnd: connected to guest root shell
lnd: (connecting took 0.00 seconds)
lnd: (connecting took 0.00 seconds)
(0.00 seconds)
(0.00 seconds)
error:
error: 
Traceback (most recent call last):
Traceback (most recent call last):
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 897, in run_tests
    exec(tests, globals())
    exec(tests, globals())
  File "<string>", line 1, in <module>
  File "<string>", line 1, in <module>
  File "<string>", line 2, in <module>
  File "<string>", line 2, in <module>
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 348, in wait_for_unit
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 348, in wait_for_unit
    retry(check_active)
    retry(check_active)
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 136, in retry
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 136, in retry
    if fn(False):
    if fn(False):
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 330, in check_active
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 330, in check_active
    info = self.get_unit_info(unit, user)
    info = self.get_unit_info(unit, user)
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 351, in get_unit_info
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 351, in get_unit_info
    status, lines = self.systemctl('--no-pager show "{}"'.format(unit), user)
    status, lines = self.systemctl('--no-pager show "{}"'.format(unit), user)
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 382, in systemctl
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 382, in systemctl
    return self.execute("systemctl {}".format(q))
    return self.execute("systemctl {}".format(q))
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 400, in execute
  File "/nix/store/kywf23qy7r8857ba5m0z1shjswrf2qd1-nixos-test-driver/bin/.nixos-test-driver-wrapped", line 400, in execute
    self.shell.send(out_command.encode())
    self.shell.send(out_command.encode())
BrokenPipeError: [Errno 32] Broken pipe
BrokenPipeError: [Errno 32] Broken pipe
cleaning up
cleaning up
killing lnd (pid 7)
killing lnd (pid 7)
(0.00 seconds)
(0.00 seconds)
builder for '/nix/store/mhfwvz0cza8gpqli1wqh78jmkvk50100-vm-test-run-prometheus-lnd-exporter.drv' failed with exit code 1
error: --- Error ----------------------------------------------------- nix-build
build of '/nix/store/mhfwvz0cza8gpqli1wqh78jmkvk50100-vm-test-run-prometheus-lnd-exporter.drv' failed
```
I don't run nixos tests much, so there could be some problem with my machine/setup.
