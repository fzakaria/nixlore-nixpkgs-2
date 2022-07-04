From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/test-driver: Failing subtests break interactive testing sessions
Date: Mon, 04 Jul 2022 09:27:41 +0000
Message-ID: <180089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180089
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
During an interactive NixOS test, a failed subtest stops the VM entirely instead of dropping the tester back to the interactive python shell.

### Steps To Reproduce
I have a proof of concept in [yayayayaka/nixpkgs](https://github.com/NixOS/nixpkgs/commit/3fcf21dedf50b467418a08919a5c8442508408f2):

Steps to reproduce the behavior:
1. `git clone https://github.com/yayayayaka/nixpkgs.git -b broken-nixos-subtest`
2. `cd nixpkgs`
3. `nix build -f . nixosTests.broken-nixos-subtest.driverInteractive`
4. `./result/bin/nixos-test-driver --interactive`
5. `test_script()`

### Expected behavior
The tester should be dropped back to the interactive python shell.

### Screenshots
The last relevant lines from the VM:
```
lab: output: 
Test "make a test fail (should bring you back to the python console)" failed with error: "command `exit 1` failed (exit code 1)"
cleanup
kill machine (pid 1516527)
lab # [    5.855867] systemd[1]: Starting Logrotate configuration check...qemu-kvm: terminating on signal 15 from pid 1516521 (/nix/store/7l0dc127v4c2m3yar0bmqy9q6sfmypin-python3-3.9.13/bin/)
(finished: cleanup, in 0.06 seconds)
```
### Notify maintainers

(no meta attribute present in `nixos/lib/test-driver/default.nix`)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.6, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/etc/src/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/180089
