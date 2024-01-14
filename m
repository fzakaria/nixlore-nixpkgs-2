From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.9-0 -> 1.3.0-0
Date: Sun, 14 Jan 2024 18:23:22 +0000
Message-ID: <254992.c1891024983@nixpkgs.nixlore.dev>
In-Reply-To: <254992@nixpkgs.nixlore.dev>
References: <254992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254992#issuecomment-1891024983
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that correcting the offset fixes the test : 
```
(finished: must succeed: strace scanimage -L 2>&1, in 16.55 seconds)
machine: must succeed: cat /etc/opt/brother/scanner/brscan5/brsanenetdevice.cfg
(finished: must succeed: cat /etc/opt/brother/scanner/brscan5/brsanenetdevice.cfg, in 0.04 seconds)
machine: must succeed: scanimage -L
machine # [   15.788614] systemd-udevd[485]: /nix/store/zsac4rlb72g3cp66f675qpa8j9w9qnil-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules:17 Invalid key 'SYSFS'
machine # [   18.970700] systemd-udevd[485]: /nix/store/zsac4rlb72g3cp66f675qpa8j9w9qnil-udev-rules/49-brother-mfp-brscan5-1.0.2-2.rules:17 Invalid key 'SYSFS'
(finished: must succeed: scanimage -L, in 4.15 seconds)
device `brother5:net1;dev0' is a Brother b ADS-1200
device `brother5:net1;dev1' is a Brother a ADS-1200

(finished: run the VM test script, in 20.76 seconds)
test script finished in 20.82s
cleanup
kill machine (pid 6)
machine # qemu-kvm: terminating on signal 15 from pid 4 (/nix/store/vagb0sjv83ybi435i6iiv10hjrdghph9-python3-3.10.12/bin/python3.10)
(finished: cleanup, in 0.20 seconds)
kill vlan (pid 5)
/nix/store/x48cvgmb6w9naj91wsv2vki9hapd6zvw-vm-test-run-brscan5
```

Will push the changes.
