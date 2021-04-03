From: "zzantares" <zzantares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] haskell-modules: Fixes build for beam-* and postgresql-simple-migration
Date: Sat, 03 Apr 2021 21:10:43 +0000
Message-ID: <118434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118434
X-GitHub-Login: zzantares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following packages now are able to build:
  - `beam-core`
  - `beam-migrate`
  - `beam-postgres` (unsure about removing existing override)
  - `postgresql-simple-migration`

###### Motivation for this change

Beam packages are marked as broken due version bounds on `aeson` dependency not satisfied, by applying `doJailbreak` they build and work fine.

###### Things done

On `NixOS`, the following now works:

```
$ nix-build --no-out-link -A haskellPackages.beam-core --arg config '{ allowBroken = true; }'
$ nix-build --no-out-link -A haskellPackages.beam-migrate --arg config '{ allowBroken = true; }'
$ nix-build --no-out-link -A haskellPackages.beam-postgres --arg config '{ allowBroken = true; }'
$ nix-build --no-out-link -A haskellPackages.postgresql-simple-migration --arg config '{ allowBroken = true; }'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/118434
base-commit: 3b93976ebec94cacf928ab6db576cc994c8f710f
