From: "afterglow1284" <afterglow1284@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: protonvpn-gui: dns stops working after removing package
Date: Fri, 22 Sep 2023 20:51:32 +0000
Message-ID: <256764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256764
X-GitHub-Login: afterglow1284
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.
After removing the package protonvpn-gui, resolved changed the dns interface to ipv6leakintrf0, blocking any dns requests even after rebuilding the configuration
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install protonvpn-gui 
2. Uninstall protonvpn-gui

### Expected behavior
After removing the package, the interface ipv6leakintrf0 it created should be removed as well

### Additional context
the issue was solved after removing the interface using 
```sudo ip link delete ipv6leakintrf0```
and running the garbage collector, I do not know which step actually fixed the issue

### Notify maintainers

@wolfangaukang

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.3-zen1, NixOS, 23.11 (Tapir), 23.11pre527133.5ba549eafcf3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/256764
