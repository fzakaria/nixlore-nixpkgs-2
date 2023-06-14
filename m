From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildNimPackage: doCheck by default
Date: Wed, 14 Jun 2023 12:05:49 +0000
Message-ID: <237738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237738
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This should have always been the default.

###### Things done

Tested with:
```nix
let pkgs = import ./. { };
in pkgs.symlinkJoin {
  name = "nimPackages";
  paths = pkgs.lib.pipe pkgs.nimPackages [
    builtins.attrValues
    (builtins.filter pkgs.lib.isDerivation)
  ];
}
```

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237738
base-commit: eafbb465a91939b9a47bc05fcef0f948903755c1
