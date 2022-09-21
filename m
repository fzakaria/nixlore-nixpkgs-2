From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keepassxc tests are failing
Date: Wed, 21 Sep 2022 13:37:33 +0000
Message-ID: <192247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192247
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

#175104 introduced a regression in `nixos/tests/keepassxc.nix`

Reproducible using `nix-build nixos/tests/keepassxc.nix`

### Build log

```
error: builder for '/nix/store/v169qf39icb49phzd86fnyfczlmyz9c2-vm-test-run-keepassxc.drv' failed with exit code 1;
       last 10 log lines:
       > machine # [   35.686089] traps: .keepassxc-wrap[995] trap int3 ip:7f3232b0e19f sp:7ffecedcb200 error:0 in libglib-2.0.so.0.7200.3[7f3232ad0000+8c000]
       > (finished: must succeed: sleep 5, in 5.08 seconds)
       > machine: must succeed: ps -e | grep keepassxc
       > machine: output:
       > Test "Can open existing database" failed with error: "command `ps -e | grep keepassxc` failed (exit code 1)"
       > cleanup
       > kill machine (pid 6)
       > machine # qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/sz0j8k8ljh7y8qgyfxgqb3ws11bcy4gs-python3-3.10.6/bin/python3.10)
       > (finished: cleanup, in 0.04 seconds)
       > kill vlan (pid 5)
       For full logs, run 'nix log /nix/store/v169qf39icb49phzd86fnyfczlmyz9c2-vm-test-run-keepassxc.drv'.
```

### Notify maintainers

@turion @jonafato 

### Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.1-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20220918.f677051`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - nixpkgs: `/nix/store/iw3xi0bfszikb0dmyywp7pm590jvbqvs-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/192247
