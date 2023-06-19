From: "d-xo" <d-xo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spark2014
Date: Mon, 19 Jun 2023 20:30:54 +0000
Message-ID: <238644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238644
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

1. build spark2014

### Build log

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/vjdz2f0j9lzy652y0qa18mfbzwwjyhj2-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
tar: gcc-12.2.0/gcc/ada: Not found in archive
tar: Exiting with failure status due to previous errors
/nix/store/74l4x6m97bvry7ccxv51h952ayvg2j46-stdenv-linux/setup: line 144: pop_var_context: head of shell_variables not a function context
```

### Notify maintainers

@jiegec

### Metadata

```console
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.1, NixOS, 23.05 (Stoat), 23.05.20230510.d957972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.0`
 - nixpkgs: `/nix/store/gaw9s5ynkvshgijgqy67j2rrlq7cbnv9-source`
```

I ran `nix develop` against the following flake:

```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/04af42f3b31dba0ef742d254456dc4c14eedac86";

  outputs = { self, nixpkgs }: let
    pkgs = nixpkgs.legacyPackages.x86_64-linux;
  in {
    devShell.x86_64-linux = pkgs.mkShell {
      packages = [ pkgs.spark2014 ];
    };
  };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238644
