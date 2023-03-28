From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virsh cannot start default network due to iptables error
Date: Tue, 28 Mar 2023 16:34:32 +0000
Message-ID: <223594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223594
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
the default network for libvirtd cannot be started

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable firewall using `networking.firewall.enable = true;`
2. enable libvirtd and qemu using `virtualization.libvirtd.enable = true;`
3. add your user to the `libvirtd` group, and relog to apply changes
4. attempt to start the default network using `sudo virsh net-start default`
5. observe the error:
```txt
$ sudo virsh net-start default
error: Failed to start network default
error: internal error: Failed to apply firewall rules /nix/store/6xk3cwvsxnbvbgpsqf78lmaxi2falap4-iptables-1.8.8/bin/iptables -w --table nat --insert POSTROUTING --jump LIBVIRT_PRT: iptables v1.8.8 (nf_tables):  CHAIN_ADD failed (No such file or directory): chain POSTROUTING
```

### Expected behavior
The default network should be started to be used by qemu and virt-manager.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
The chain iptables sees as "missing" is already there.
```txt
$  sudo iptables -t nat -L                                             
[sudo] password for notashelf: 
Chain PREROUTING (policy ACCEPT)
target     prot opt source               destination         

Chain INPUT (policy ACCEPT)
target     prot opt source               destination         

Chain OUTPUT (policy ACCEPT)
target     prot opt source               destination         

Chain POSTROUTING (policy ACCEPT)
target     prot opt source               destination         

Chain LIBVIRT_PRT (0 references)
target     prot opt source               destination 
```

additionally, a comment on a [possibly relevant pull request](https://github.com/NixOS/nixpkgs/pull/164078#issuecomment-1076414209):

> I got `network default is not active` when start VM. And
> 
> ```
> sudo virsh net-start default
> error: Failed to start network default
> error: internal error: Failed to apply firewall rules /nix/store/6lsqk2s082fw0dwcgqg0mg9hgyhv8265-iptables-1.8.7/bin/iptables -w --table nat --insert POSTROUTING --jump LIBVIRT_PRT: iptables v1.8.7 (nf_tables):  CHAIN_ADD failed (No such file or directory): chain POSTROUTING
> ```
> 
> Is this related? Thanks!

by @linsui 


### Notify maintainers

@duament - `modules/services/networking/firewall-iptables.nix`
@alexbakker - `nixos/modules/virtualisation/libvirtd.nix`


### Metadata
```txt
$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.8, NixOS, 23.05 (Stoat), 23.05.20230327.4bb072f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/store/g738q3jxmym83jx24d422nwc0nas4zyv-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223594
