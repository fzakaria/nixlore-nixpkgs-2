From: "cch000" <cch000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: supergfxctl -S fails with: GFX fail: get_runtime_status: Could not find dGPU
Date: Wed, 21 Jun 2023 22:47:05 +0000
Message-ID: <239059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239059
X-GitHub-Login: cch000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
supergfxctl -S fails with: GFX fail: get_runtime_status: Could not find dGPU

### Steps To Reproduce
1. enable supergfxd
2. run supergfxctl -S

### Expected behavior
Returns dgpu state

### Fixed adding the following line: 
```nix
  systemd.services.supergfxd.path = [ pkgs.pciutils ];
```

### Notify maintainers
@K900 @nazarewk @aacebedo 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.8, NixOS, 23.11 (Tapir), 23.11.20230617.04af42f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239059
