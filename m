From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell.packages.ghc922.servant-server fails to build
Date: Sun, 05 Jun 2022 17:06:39 +0000
Message-ID: <176423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176423
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix build nixpkgs#haskell.packages.ghc922.servant-server`

### Build log
```
@nix { "action": "setPhase", "phase": "setupCompilerEnvironmentPhase" }
setupCompilerEnvironmentPhase
Build with /nix/store/7idwy2bg4zk1d5ygz5aa5nng18qnv2am-ghc-9.2.2.
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/kpnq3sbkiyi0ghi06w5s8mbvf551jp2b-servant-server-0.19.1.tar.gz
source root is servant-server-0.19.1
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file servant-server-0.19.1/test/Spec.hs
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
Replace Cabal file with edited version from mirror://hackage/servant-server-0.19.1/revision/2.cabal.
applying patch /nix/store/wbx5kbi27ich390z99zr6ldcxmyxpns8-61d0d14b5cb01db3d589101b3f17b0178f52e386.diff
patching file src/Servant/Server/Internal.hs
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file src/Servant/Server/Internal.hs.rej
```
### Additional context
NixOS, nixpkgs flake 236cc2971ac72acd90f0ae3a797f9f83098b17ec

### Notify maintainers

Probably @guibou and Haskell team, but I’m not sure how to ping teams

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[goldstein@think:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.0, NixOS, 22.11 (Raccoon), 22.11.20220603.236cc29`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-21.05pre291486.900115a4f7f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/176423
