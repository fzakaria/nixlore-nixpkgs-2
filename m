From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-container: Run containers using unified cgroup hierarchy
Date: Mon, 17 Oct 2022 12:28:59 +0000
Message-ID: <196413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196413
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Containers spawned by nixos-container fall back to old cgroup hierarchy, which does not support proper delegation of resource limits to processes running in that container.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-container create test --auto-start`
2. `nixos-container root-login test`
    3. `systemctl status` will show Tainted: cgroupsv1
    4. `mount | grep cgroup` will show a mount `type cgroup`
    5. `systemd-run --scope -G -p MemoryMax=4G -p MemorySwapMax=10M nix shell nixpkgs#ruby_3_1 -c ruby -e '(1 << 100).times.to_a'` This will be allowed to consume all memory of the machine until it runs out, the 4G cap is not enforced

### Expected behavior
I expected the container to use a unified cgroup hierarchy, same as on the host, with full delegation and control over its subtree.

### Metadata
```console
# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.14, NixOS, 22.11 (Raccoon), 22.11.20221014.4428e23`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager, nixos"`
 - channels(kuba): `"home-manager, nixpkgs"`
 - nixpkgs: `/nix/store/r2s8wcc8n4c72p9zg5gsacg8nmdhjvka-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196413
