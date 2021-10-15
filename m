From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nftables with flow offload referencing VLAN network interfaces starts too early
Date: Fri, 15 Oct 2021 20:17:54 +0000
Message-ID: <141802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141802
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have a firewall box running nix, which defines VLAN network interfaces, which it manages with nftables. I attempted to add a flow offload table, but when that gets added, `nftables.service` fails to start with the following error:

```
Oct 15 20:04:05 bauxerl dpdjsy56ck3mim9bh4lsanscq165f4n0-nftables-rules[1064]: In file included from /nix/store/dpdjsy56ck>
Oct 15 20:04:05 bauxerl dpdjsy56ck3mim9bh4lsanscq165f4n0-nftables-rules[1064]: /nix/store/88iy1rd1dgvmh2b0w00c3xwgkkqh4bmx>
Oct 15 20:04:05 bauxerl dpdjsy56ck3mim9bh4lsanscq165f4n0-nftables-rules[1064]:   flowtable f_clients {
Oct 15 20:04:05 bauxerl dpdjsy56ck3mim9bh4lsanscq165f4n0-nftables-rules[1064]:             ^^^^^^^^^
Oct 15 20:04:05 bauxerl dpdjsy56ck3mim9bh4lsanscq165f4n0-nftables-rules[1064]: In file included from /nix/store/dpdjsy56ck>
Oct 15 20:04:05 bauxerl dpdjsy56ck3mim9bh4lsanscq165f4n0-nftables-rules[1064]: /nix/store/88iy1rd1dgvmh2b0w00c3xwgkkqh4bmx>
Oct 15 20:04:05 bauxerl dpdjsy56ck3mim9bh4lsanscq165f4n0-nftables-rules[1064]:     ip protocol { tcp, udp } flow offload @>
Oct 15 20:04:05 bauxerl dpdjsy56ck3mim9bh4lsanscq165f4n0-nftables-rules[1064]:                              ^^^^^^^^^^^^^^>
```

I'm fairly certain this is due to the boot order: systemd first starts `nftables` (before `networking-pre`), and then sometime after it sets up VLAN interfaces. Since the interfaces referenced in the flowtable definition are "real" interfaces and not just name, they have to exist before the nftable config can be loaded.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Define at least one LAN interface named "clients"
2. add a flowtable in an nftables filter table like this:
```
      flowtable f_clients {
        hook ingress priority 0;
        devices = { clients };
      }
```
3. reboot the machine and observe the boot order

### Expected behavior
VLANs would be set up before nftables gets started

### Notify maintainers
@Mic92 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.70, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210922_bcd73eb`
 - nixpkgs: `/nix/store/52c4vhw245jsmmb5npqlz9pkifzairsc-source`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: networking.nftables.ruleset
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/141802
