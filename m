From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-lnd-exporter: unstable-2020-12-04 -> unstable-2021-03-26, fix test
Date: Wed, 07 Apr 2021 14:48:37 +0000
Message-ID: <118630.r630105632@nixpkgs.nixlore.dev>
In-Reply-To: <118630@nixpkgs.nixlore.dev>
References: <118630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118630#pullrequestreview-630105632
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff LGTM
* [x] Commits LGTM
* [x] Builds via ``nix-review`` on x86-64-linux:
```
1 package built:
prometheus-lnd-exporter
```
* [ ] Nixos tests fail:
```
running the VM test script
apcupsd: starting vm
apcupsd: starting vm
apcupsd # Formatting '/build/vm-state-apcupsd/apcupsd.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=536870912 lazy_refcounts=off refcount_bits=16
apcupsd # Formatting '/build/vm-state-apcupsd/apcupsd.qcow2', fmt=qcow2 cluster_size=65536 extended_l2=off compression_type=zlib size=536870912 lazy_refcounts=off refcount_bits=16
apcupsd # Could not access KVM kernel module: Permission denied
apcupsd # Could not access KVM kernel module: Permission denied
apcupsd # qemu-system-x86_64: failed to initialize kvm: Permission denied
apcupsd # qemu-system-x86_64: failed to initialize kvm: Permission denied
apcupsd: QEMU running (pid 7)
apcupsd: QEMU running (pid 7)
apcupsd: waiting for the VM to finish booting
apcupsd: waiting for the VM to finish booting
apcupsd: connected to guest root shell
apcupsd: connected to guest root shell
apcupsd: (connecting took 0.00 seconds)
apcupsd: (connecting took 0.00 seconds)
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
killing apcupsd (pid 7)
killing apcupsd (pid 7)
(0.00 seconds)
(0.00 seconds)
builder for '/nix/store/ciqfgbblkhb5iv96y4qjx1id8jg1bvpv-vm-test-run-prometheus-apcupsd-exporter.drv' failed with exit code 1
```
