From: "thomasfire" <thomasfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: jetbrains.clion - hash mismatch
Date: Mon, 29 May 2023 02:15:32 +0000
Message-ID: <234716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234716
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build jetbrains.clion from nixos-unstable/master/beta

### Build log

```
CLion> trying https://download.jetbrains.com/cpp/CLion-2023.1.3.tar.gz
CLion>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
CLion>                                  Dload  Upload   Total   Spent    Left  Speed
CLion> 100   138  100   138    0     0    147      0 --:--:-- --:--:-- --:--:--   147
CLion> 100  818M  100  818M    0     0  89.8M      0  0:00:09  0:00:09 --:--:--  103M
error: hash mismatch in fixed-output derivation '/nix/store/bd4biwm004sgpal5mynqkp033zbn6mzx-CLion-2023.1.3.tar.gz.drv':
         specified: sha256-fqan0YysXHyJo+HdTThw90di1Mk3jDGjdT/Tf1DPKDI=
            got:    sha256-tfPwsnCi7UeLJyVHwqRKK58wvnQNWpZchSSgHpos8ZE=
error: 1 dependencies of derivation '/nix/store/rpjjscxvbdypg350lkmy54855950nqa0-clion-2023.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0xrzq9s7wwia2ddkby4kbbwnplm38aya-nix-shell-env.drv' failed to build
```

### Additional context

Building via development shell:

```nix
{
  description = "A simple flake to install jetbrains clion";
  inputs = {
    unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-22.11";
  };
  outputs = { self, nixpkgs, unstable }: {
    # unspkgs = import unstable { config = { allowUnfree = true; }; };
    devShell.x86_64-linux = with nixpkgs.legacyPackages.x86_64-linux; mkShell {
      buildInputs = [ 
       (import unstable {inherit system; config = { allowUnfree = true; }; }).jetbrains.clion 
       rustup
       ...
      ];
    };
  };
}
```

### Notify maintainers

@fabianhjr

---
GitHub: https://github.com/NixOS/nixpkgs/issues/234716
