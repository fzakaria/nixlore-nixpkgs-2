From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot see iptables masquerade rule set by systemd since 21.11
Date: Fri, 21 Jan 2022 10:30:26 +0000
Message-ID: <156041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156041
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On NixOS 21.05, when setting [`IPMasquerade = "yes";`](https://www.freedesktop.org/software/systemd/man/systemd.network.html#IPMasquerade=) on my WireGuard interface via option [`systemd.network.networks.<name>.networkConfig`](https://nixos.org/manual/nixos/stable/options.html#opt-systemd.network.networks._name_.networkConfig), I could see the result of this settings by running:
```sh
# iptables -t nat -L -v
Chain PREROUTING (policy ACCEPT 1 packets, 60 bytes)
 pkts bytes target     prot opt in     out     source               destination         

Chain INPUT (policy ACCEPT 1 packets, 60 bytes)
 pkts bytes target     prot opt in     out     source               destination         

Chain OUTPUT (policy ACCEPT 17 packets, 1504 bytes)
 pkts bytes target     prot opt in     out     source               destination         

Chain POSTROUTING (policy ACCEPT 17 packets, 1504 bytes)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 MASQUERADE  all  --  any    any     10.201.0.0/24        anywhere
```
Since NixOS 21.11 however, altought the masquerade works, I cannot see anything with iptables commands:
```sh
# iptables -t nat -L -v
# Warning: iptables-legacy tables present, use iptables-legacy to see them
Chain PREROUTING (policy ACCEPT 0 packets, 0 bytes)
 pkts bytes target     prot opt in     out     source               destination         

Chain INPUT (policy ACCEPT 0 packets, 0 bytes)
 pkts bytes target     prot opt in     out     source               destination         

Chain OUTPUT (policy ACCEPT 0 packets, 0 bytes)
 pkts bytes target     prot opt in     out     source               destination         

Chain POSTROUTING (policy ACCEPT 0 packets, 0 bytes)
 pkts bytes target     prot opt in     out     source               destination         

# iptables-legacy -t nat -L -v
Chain PREROUTING (policy ACCEPT 3 packets, 296 bytes)
 pkts bytes target     prot opt in     out     source               destination         

Chain INPUT (policy ACCEPT 1 packets, 176 bytes)
 pkts bytes target     prot opt in     out     source               destination         

Chain OUTPUT (policy ACCEPT 0 packets, 0 bytes)
 pkts bytes target     prot opt in     out     source               destination         

Chain POSTROUTING (policy ACCEPT 2 packets, 120 bytes)
 pkts bytes target     prot opt in     out     source               destination
```
As discussed on the Discourse topic [Cannot see iptables masquerade rule since 21.11](https://discourse.nixos.org/t/cannot-see-iptables-masquerade-rule-since-21-11/17228), I suspect this is linked to the following change in NixOS 21.11 (PR https://github.com/NixOS/nixpkgs/pull/81172):

> iptables now uses nf_tables backend.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Configure an interface with `systemd.network.networks.<name>.networkConfig.IPMasquerade = "yes";` on a system running NixOS 21.11
2. Run `iptables -t nat -L -v`
3. Notice the lack of information about the IP masquerade
```sh
# iptables -t nat -L -v
[…]
Chain POSTROUTING (policy ACCEPT 0 packets, 0 bytes)
 pkts bytes target     prot opt in     out     source               destination        
```
### Expected behavior
The IP masquerade should be visible like in NixOS 21.05:
```sh
# iptables -t nat -L -v
[…]
Chain POSTROUTING (policy ACCEPT 17 packets, 1504 bytes)
 pkts bytes target     prot opt in     out     source               destination         
    0     0 MASQUERADE  all  --  any    any     10.201.0.0/24        anywhere
```
### Notify maintainers
@fpletz @misuzu

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.91, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156041
