From: "scotttrinh" <scotttrinh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_edgedb_2.3.1_=E2=86=92_3.0?=
Date: Mon, 10 Jul 2023 16:15:43 +0000
Message-ID: <241327.c1629273862@nixpkgs.nixlore.dev>
In-Reply-To: <241327@nixpkgs.nixlore.dev>
References: <241327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241327#issuecomment-1629273862
X-GitHub-Login: scotttrinh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sirkonst 

We recently added a git submodule with shared tests, and the latest CLI builds relevant tests programmatically in the `cargo build` phase, but we need `fetchSubmodules = true` in the `fetchFromGitHub`.

Tested locally, and this works:

```nix
      edgedb-dev = pkgs.edgedb.overrideAttrs (oldAttrs: rec {
        version = "dev";
        src = pkgs.fetchFromGitHub {
          owner = "edgedb";
          repo = "edgedb-cli";
          rev = "d50d0764805f34fe1b0c1db0c11254c6b97ada04";
          sha256 = "sha256-k4S8BvdecSqyUIHjt9OAy9/nAEdq5ZGpd5U4SWUtEj0=";
          fetchSubmodules = true;
        };
        cargoDeps = pkgs.rustPlatform.importCargoLock {
          lockFile = src + "/Cargo.lock";
          outputHashes = {
            "edgedb-derive-0.5.0" = "sha256-y/mN0XuJtQBtkLmbk2s7hK5joGEH5Ge6sLCD88WyL9o=";
            "edgeql-parser-0.1.0" = "sha256-Y3gXxPuR7qnTL4fu2nZIa3e20YV1fLvm2jHAng+Ke2Q=";
            "rexpect-0.5.0" = "sha256-vstAL/fJWWx7WbmRxNItKpzvgGF3SvJDs5isq9ym/OA=";
            "rustyline-8.0.0" = "sha256-CrICwQbHPzS4QdVIEHxt2euX+g+0pFYe84NfMp1daEc=";
            "serde_str-1.0.0" = "sha256-CMBh5lxdQb2085y0jc/DrV6B8iiXvVO2aoZH/lFFjak=";
            "indexmap-2.0.0-pre" = "sha256-QMOmoUHE1F/sp+NeDpgRGqqacWLHWG02YgZc5vAdXZY=";
          };
        };
      });
```
