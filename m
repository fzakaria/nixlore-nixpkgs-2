From: "nalves599" <nalves599@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: module services/pixiecore: not working with firewall enabled
Date: Tue, 29 Aug 2023 10:32:30 +0000
Message-ID: <252116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252116
X-GitHub-Login: nalves599
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When `networking.firewall.enable` is `true` and option [services.pixiecore.openFirewall](https://search.nixos.org/options?channel=23.05&show=services.pixiecore.openFirewall) is `true`, boot through PXE doesn't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable firewall (i.e. `networking.firewall.enable = true;`) 
2. Enable Pixiecore service (i.e. `services.pixiecore.enable = true;`)
3. Open firewall ports using the Pixiecore option (i.e. `services.pixiecore.openFirewall = true;`)
4. Boot a different machine on the same subnet using PXE.
5. (The machine will fail to boot through PXE and it'll try another boot option because Pixiecore doesn't answer `Boot Request` on port `4011/UDP`).

### Expected behavior
Boot through PXE should work using Pixiecore with Firewall enabled and without manually add port `4011/UDP` on Firewall.

### Additional context
To check the problem we can use `tcpdump` or `wireshark` on the Pixiecore server and check that the host doesn't send a reply `Boot Request` packet.

After testing and enabling port `4011/UDP` on the firewall, boot through PXE started working. 

Solution:
- Move port `4011` from `networking.firewall.allowedTCPPorts` to `networking.firewall.UDPPorts`.
- Fix [this comment](https://github.com/NixOS/nixpkgs/blob/548e2d074183f62175cf9035eb95a61b9e3c1d01/nixos/modules/services/networking/pixiecore.nix#L19)

### Notify maintainers

@bbigras @danderson 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.39, NixOS, 23.05 (Stoat), 23.05.20230723.ac1acba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-22.11"`
 - channels(nalves599): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/252116
