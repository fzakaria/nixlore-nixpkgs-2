From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Baserow is broken
Date: Wed, 24 Aug 2022 18:51:27 +0000
Message-ID: <188212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188212
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `baserow`
2. it will err out with missing dependency: `uvloop`

### Build log
```
[...]
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/source/backend/dist /build/source/backend
Processing ./baserow-1.10.2-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement uvloop (from baserow) (from versions: none)
ERROR: No matching distribution found for uvloop
```

### Additional context

It seems I am building the 1.10.2, but it was initialized at 1.10.1 in 6323269208f036bc6c4140fc72251f8505bf8073 and I do not find the upgrade commit, I do not understand if it was a mistake.

### Notify maintainers

@onny 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nsp nix-info --run "nix-info -m"                                                 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.11 (Raccoon), 22.11pre402830.5e804cd8a27`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"home-manager, nixos, sops-nix"`
 - channels(raito): `"home-manager, nixgl, nixpkgs-21.11pre319254.b5182c214fa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188212
