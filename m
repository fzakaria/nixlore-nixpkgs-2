From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixosTests.virtualbox: fix
Date: Mon, 27 Jun 2022 00:37:35 +0000
Message-ID: <179235.c1166698177@nixpkgs.nixlore.dev>
In-Reply-To: <179235@nixpkgs.nixlore.dev>
References: <179235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179235#issuecomment-1166698177
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your comment regarding build failures on AMD CPUs got me curious and I started a build on my Ryzen CPU. To my surprise, it didn't fail. Do you know if the failures occurred on each build before or only sometimes?
Repro:
```
git fetch origin pull/179235/head:virtualbox-tests && git checkout virtualbox-tests && cd nixos/tests

vim virtualbox.nix
# change this line
-      virtualisation.qemu.options = ["-cpu" "kvm64,vmx=on"];
+     virtualisation.qemu.options = ["-cpu" "kvm64,svm=on"];

nix-build virtualbox.nix

[...]
machine: must succeed: rm -rf /home/alice/vboxshare-test2
(finished: must succeed: rm -rf /home/alice/vboxshare-test2, in 0.02 seconds)
machine: must succeed: mkdir -p /home/alice/vboxshare-test2
(finished: must succeed: mkdir -p /home/alice/vboxshare-test2, in 0.02 seconds)
machine: must succeed: chown alice:users /home/alice/vboxshare-test2
(finished: must succeed: chown alice:users /home/alice/vboxshare-test2, in 0.02 seconds)
machine: must succeed: su - alice -c 'VBoxManage unregistervm test2 --delete'
machine # [  163.484701] su[1686]: Successful su for alice by root
machine # [  163.486364] su[1686]: pam_unix(su:session): session opened for user alice(uid=1000) by (uid=0)
machine # 0%...10%...20%...30%...40%...50%...60%...70%...80%...90%...100%
machine # [  163.563312] su[1686]: pam_unix(su:session): session closed for user alice
(finished: must succeed: su - alice -c 'VBoxManage unregistervm test2 --delete', in 0.10 seconds)
(finished: run the VM test script, in 163.94 seconds)
test script finished in 163.97s
cleanup
kill machine (pid 8)
machine # qemu-kvm: terminating on signal 15 from pid 6 (/nix/store/6wiycdxh63mk4krdd75db0hshicna6yy-python3-3.10.4/bin/python3.10)
(finished: cleanup, in 0.03 seconds)
kill vlan (pid 7)
/nix/store/sczf21n8cz1wjmbldh2z1m2f99xr3zzi-vm-test-run-virtualbox-headless
/nix/store/5k2dxz4mfy5zlihc7ny37vi06frn4li8-vm-test-run-virtualbox-host-usb-permissions
/nix/store/52pq8r9db69p006plqkayg1swcv5icbn-vm-test-run-virtualbox-net-hostonlyif
/nix/store/mm5lx9b4abh5qvfpx6kpx9qx6j8qlaiw-vm-test-run-virtualbox-simple-cli
/nix/store/d83b3kz4jiql6crazccy4w78p4mxpcbp-vm-test-run-virtualbox-simple-gui
/nix/store/v7zbg666yrp6016vghg33a2m1azh0zhr-vm-test-run-virtualbox-systemd-detect-virt
```

```
AMD Ryzen 7 3700X 8-Core Processor
Linux 5.15.47
```
