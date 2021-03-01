From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Agda fails to build Hello world
Date: Mon, 01 Mar 2021 23:23:28 +0000
Message-ID: <114787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114787
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

```
% cat leftpad.agda
module leftpad where

open import IO

main = run (putStrLn "Hello, World!")
% agda leftpad.agda
Checking leftpad (/home/suhr/Projects/agda-examples/leftpad.agda).
/home/suhr/Projects/agda-examples/leftpad.agda:3,1-15
Failed to find source of module IO in any of the following
locations:
  /home/suhr/Projects/agda-examples/IO.agda
  /home/suhr/Projects/agda-examples/IO.lagda
  /nix/store/kyqkdysxq61v6z0s6wsk1lccilqnch7c-Agda-2.6.1.3-data/share/ghc-8.10.4/x86_64-linux-ghc-8.10.4/Agda-2.6.1.3/lib/prim/IO.agda
  /nix/store/kyqkdysxq61v6z0s6wsk1lccilqnch7c-Agda-2.6.1.3-data/share/ghc-8.10.4/x86_64-linux-ghc-8.10.4/Agda-2.6.1.3/lib/prim/IO.lagda
when scope checking the declaration
  open import IO
```

**To Reproduce**
Steps to reproduce the behavior:
1. Install `agdaPlus = pkgs.agda.withPackages (p: [ p.standard-library p.cubical ]);` with `nix profile install self#agdaPlus`
2. Create a file containing Hello world in Agda
3. Try to build Hello world

**Expected behavior**
Agda should find the standard library.

**Additional context**
There's no documentation on how to make a usable Agda environment in NixOS.

**Notify maintainers**
cc @turion @alexarice 

**Metadata**
```
% nix shell self#nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.11.0, NixOS, 21.05.20210228.0aeba64 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201205_a5d85d0`
 - channels(root): `"home-manager, nixos-21.05pre271444.9816b99e71c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/114787
