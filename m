From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: make extendModules retain pkgs on nixos configs
Date: Fri, 28 Jul 2023 16:54:03 +0000
Message-ID: <245910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245910
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Before change, without `extendModules`:
```
nix-repl> :p (lib.nixosSystem { modules = [ { nixpkgs.hostPlatform = "x86_64-linux"; boot.loader.grub.enable = false; boot.initrd.enable = false; } ]; }).pkgs.nixos-rebuild  
«derivation /nix/store/30hqx7sxjia00mm1imdwz848gjy142s8-nixos-rebuild.drv»
```

Before change, with `extendModules`:
```
nix-repl> :p ((lib.nixosSystem { modules = [ { nixpkgs.hostPlatform = "x86_64-linux"; boot.loader.grub.enable = false; boot.initrd.enable = false; } ]; }).extendModules { modules = []; }).pkgs.nixos-rebuild                                
error: attribute 'pkgs' missing

       at «string»:1:1:

            1| ((lib.nixosSystem { modules = [ { nixpkgs.hostPlatform = "x86_64-linux"; boot.loader.grub.enable = false; boot.initrd.enable = false; } ]; }).extendModules { modules = []; }).pkgs.nixos-rebuild
```

After change, with `extendModules`:
```
nix-repl> :p ((lib.nixosSystem { modules = [ { nixpkgs.hostPlatform = "x86_64-linux"; boot.loader.grub.enable = false; boot.initrd.enable = false; } ]; }).extendModules { modules = []; }).pkgs.nixos-rebuild
«derivation /nix/store/30hqx7sxjia00mm1imdwz848gjy142s8-nixos-rebuild.drv»
```

Ping @Lassulus

---
GitHub: https://github.com/NixOS/nixpkgs/pull/245910
base-commit: 3ac8c61e9d2b491ed1421c63c3c0c53df64eb489
