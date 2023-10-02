From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: MVAPICH segfaults Scalapack
Date: Mon, 02 Oct 2023 15:28:31 +0000
Message-ID: <258599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258599
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Scalapack segfaults if mvapich chosen as `mpi` provider.

### Steps To Reproduce
`nix build --impure -L --expr 'with import (builtins.fetchTarball "https://github.com/NixOS/nixpkgs/archive/refs/heads/nixpkgs-unstable.tar.gz") { overlays = [ (final: prev: { mpi = final.mvapich; }) ]; }; scalapack'`

### Expected behavior
MVAPICH2 should not segfault the standard ScaLapack test suite.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@markuskowa 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.16, NixOS, 23.11 (Tapir), 23.11.20230929.f5892dd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258599
