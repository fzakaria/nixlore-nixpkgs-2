From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firewall reload on NixOS upgrade kills networking
Date: Thu, 17 Nov 2022 11:08:12 +0000
Message-ID: <201614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201614
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have enabled `autoUpgrade` on my homelab, which is using the default NixOS firewall module. When an `autoUpgrade` occurs, or when `nixos-rebuild switch --upgrade` updates the firewall module, all networking on the server ceases to work when `firewall.service` is reloaded.

Running `iptables -L` on a local terminal hangs when it starts listing the `nixos-fw` chain.

### Steps To Reproduce
Steps to reproduce the behavior:
1. **TODO**: _isolate minimal NixOS config and test that causes the issue_
2. Activate a NixOS system generation where `firewall.service` has changed slightly (no meaningful changes to actual behavior)

### Expected behavior
The firewall reloads without interrupting the network.

### Screenshots
Excerpt from my NixOS firewall config:
```nix
networking =
{
  firewall =
  { enable = true;
    allowPing = true;
    logRefusedConnections = false;

    allowedTCPPorts = [ 22 80 443 redacted ];
    allowedUDPPorts = [ 67 68 redacted ]; # NOTE: 67/68 required for proxyDHCP

    extraCommands = ''
      iptables  -A nixos-fw -s 10.111.0.0/16          -j nixos-fw-accept
      iptables  -A nixos-fw -s 10.88.0.0/16           -j nixos-fw-accept
      iptables  -A nixos-fw -s 192.168.1.0/24         -j nixos-fw-accept
      ip6tables -A nixos-fw -s fe80::/64              -j nixos-fw-accept
      ip6tables -A nixos-fw -s fc00:111::/96          -j nixos-fw-accept
      ip6tables -A nixos-fw -s redacted:/64           -j nixos-fw-accept

      iptables  -I FORWARD  -j nixos-fw
      ip6tables -I FORWARD  -j nixos-fw

      iptables  -P FORWARD  DROP
      ip6tables -P FORWARD  DROP
      iptables  -P INPUT    DROP
      ip6tables -P INPUT    DROP
    '';
  };
  nat =
  { enable = true;
    internalInterfaces = [ "ve-+" "vb-+" "br0" ];
    externalInterface = "enp3s0";
    enableIPv6 = true;
    externalIPv6 = "redacted";

    extraCommands = ''
      iptables -t nat -A nixos-nat-post -d 10.111.0.12 -p tcp --dport 7522 -j SNAT --to-source 10.111.0.1
    '';
  };
};
```
Firewall config added to all NixOS containers:
```nix
      networking.firewall.extraCommands = ''
        iptables -A INPUT -s 10.111.0.0/16 -j ACCEPT
        ${if addr6 != ""
        then "ip6tables -A INPUT -s fc00:111::/96 -j ACCEPT"
        else ""}
      '';
```
Message from `firewall.service`:
```
iptables: Chain already exists.
Failed to reload firewall... Stopping
```
### Additional context
I am using both NixOS `systemd-nspawn` containers, and `virtualisation.oci-containers` with Podman as the backend. In the config excerpt above, `10.111.0.0/16` is the subnet used by NixOS containers.

Also, I am running `dnsmasq` on host as proxyDHCP exclusively.

The issue arising appears to correlate with NixOS 21.11, so it might be something [exclusive to `nftables`](https://github.com/NixOS/nixpkgs/pull/81172).

### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.78, NixOS, 22.05 (Quokka), 22.05.4250.6474d93e007`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(karim): `"git-goodies, nixpkgs-22.05pre363562.30d3d79b7d3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201614
