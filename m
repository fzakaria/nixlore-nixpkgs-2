From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't run vm from a folder with a too long PATH (max 85 chars)???
Date: Sun, 06 Sep 2020 20:45:57 +0000
Message-ID: <97312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97312
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I tried to run the `nixos-build-vms` (no problem) and then run the corresponding VM, with exactly the same file, from two different folders:

- `/tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghij`
- `/tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghijk`

On the folder with the longer name (the limit seems to be > 85 chars) `/tmp/.../abcdefghijk`, I get an error
```
*** buffer overflow detected ***
```but on the other smaller path, I don't have any error and qemu boots fine.

I'm not sure if the issue is from nixpkgs, from qemu, or from the python interface with qemu though, it's completely possible that the bug is qemu's.

**To Reproduce**
Steps to reproduce the behavior:
1. Create 2 folders, one with a short (<= 85 ?) path, one with a long (>85?) path. For example:
```
mkdir -p /tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghij
mkdir -p /tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghijk
```
2. In both folders, put the following `network.nix` file:
```
{
  test2 = {pkgs, config, ...}:
    {
      services.openssh.enable = true;
      environment.systemPackages = [ pkgs.lynx ];
      # nixpkgs.localSystem.system = "x86_64-linux";
    };
}
```
3. In both folders, run:
```
$ nixos-build-vms network.nix && result/bin/nixos-run-vms  
```
In the longer folder, you should get an error `buffer overflow detected `.

Here is a full session:
```
[me@myhost:~]$ mkdir -p /tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghij 

[me@myhost:~]$ mkdir -p /tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghijk

[me@myhost:~]$ cd /tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghij

[me@myhost:/tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghij]$ emacs network.nix
# [write he network.nix file as follow:]
[me@myhost:/tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghij]$ cat network.nix 
{
  test2 = {pkgs, config, ...}:
    {
      services.openssh.enable = true;
      environment.systemPackages = [ pkgs.lynx ];
      # nixpkgs.localSystem.system = "x86_64-linux";
    };
}

[me@myhost:/tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghij]$ nixos-build-vms network.nix && result/bin/nixos-run-vms  
/nix/store/fwxssy1h3j03rcsy9z7a935n055sy5d2-nixos-test-driver-unnamed
starting VDE switch for network 1
running the VM test script
starting all VMs
test2: starting vm
test2: QEMU running (pid 32728)
(0.08 seconds)
waiting for all VMs to finish
test2: waiting for the VM to power off
test2 # [    0.000000] Linux version 5.4.60 (nixbld@localhost) (gcc version 9.2.0 (GCC)) #1-NixOS SMP Fri Aug 21 11:05:39 UTC 2020
test2 # [    0.000000] Command line: console=ttyS0 panic=1 boot.panic_on_fail loglevel=7 net.ifnames=0 init=/nix/store/hr12spa37b6n4xx64drwyv074s2llpra-nixos-system-test2-20.03.2843.14006b724f3/init regInfo=/nix/store/xq0aysqwzih5qslyq93mw48k96992wc9-closure-info/registration console=ttyS0
test2 # [    0.000000] x86/fpu: Supporting XSAVE feature 0x001: 'x87 floating point registers'
[... Boots fine ...]
KeyboardInterrupt
cleaning up
killing test2 (pid 32728)
(0.03 seconds)

[me@myhost:/tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghij]$ cd ../abcdefghijk/

[me@myhost:/tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghijk]$ cp ../abcdefghij/network.nix .

[me@myhost:/tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghijk]$ cat network.nix 
{
  test2 = {pkgs, config, ...}:
    {
      services.openssh.enable = true;
      environment.systemPackages = [ pkgs.lynx ];
      # nixpkgs.localSystem.system = "x86_64-linux";
    };
}

[me@myhost:/tmp/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghi/abcdefghijk]$ nixos-build-vms network.nix && result/bin/nixos-run-vms  
/nix/store/fwxssy1h3j03rcsy9z7a935n055sy5d2-nixos-test-driver-unnamed
starting VDE switch for network 1
running the VM test script
starting all VMs
test2: starting vm
*** buffer overflow detected ***: /nix/store/h8hylgv3lydj30mxsha8n4iqbbkg5x1x-qemu-host-cpu-only-for-vm-tests-4.2.0/bin/qemu-system-x86_64 terminated
test2: QEMU running (pid 595)
(0.40 seconds)
waiting for all VMs to finish
test2: waiting for the VM to power off
(0.00 seconds)
(0.00 seconds)
(0.40 seconds)
test script finished in 0.40s
cleaning up
(0.00 seconds)
```
**Expected behavior**
I expect that running a VM in a folder with a long PATH should not be a problem.

**Notify maintainers**
@tfc

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.60, NixOS, 20.03.2843.14006b724f3 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20200721_ff314f1`
 - channels(root): `"nixos-20.03.2843.14006b724f3"`
 - channels(leo): `"home-manager-20.03, nixos-unstable-20.09pre239318.c59ea8b8a0e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97312
