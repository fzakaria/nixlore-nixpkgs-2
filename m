From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: xivauncher
Date: Tue, 02 May 2023 13:39:47 +0000
Message-ID: <229476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229476
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. add xivlauncher to packages

### Build log

```
❯ sudo nixos-rebuild switch --show-trace
warning: Git tree '/etc/nixos' is dirty
building the system configuration...
warning: Git tree '/etc/nixos' is dirty
error: builder for '/nix/store/gxz4gmhc3l54547rjdv5b1pm87fy3gvb-XIVLauncher-1.0.3-dependencies-source.drv' failed with exit code 139;
       last 1 log lines:
       > /nix/store/a4v3az5zmqfc2x3gyjgds5azgdhf9b54-stdenv-linux/setup: line 1560:     7 Segmentation fault      (core dumped) nuget init "/nix/store/dm2j46r2v3d8hsprgkkafnxl7p2zqgxx-XIVLauncher-1.0.3-nuget-deps" "$out/lib"
       For full logs, run 'nix log /nix/store/gxz4gmhc3l54547rjdv5b1pm87fy3gvb-XIVLauncher-1.0.3-dependencies-source.drv'.
error: 1 dependencies of derivation '/nix/store/bl5iv53dbzmh7a076sba79318pjsxbxs-XIVLauncher-1.0.3-nuget-source.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rmf7z8yc2x0wq2rykav3d0sni0dymdxf-dotnet-configure-hook.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8hwm9dq8v6m0srkwkcmal6n7axcq2s71-XIVLauncher-1.0.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9ch1hpjip3aa9yyn3rkknz57iz1q6730-XIVLauncher-1.0.3-fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gpicn0bwp9dnxcyqhn6xwgx668vzv5gb-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vx7pxyxssy6h38h8fzpgf9gqy777d0vs-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vgq4v6kjx4q04imb6gf8mk3h8lzsi5xa-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ww0yg3wjkz3n8sdxvn76aggz01gnjlaz-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/njq682f328kzxnpjig0ki1k9138nq3sr-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p9jynbrgsfcb86vb69p8md4ww817m5gd-nixos-system-nixos-23.05.20230430.da45bf6.drv' failed to build
```

Pinned nixpkgs version from `flake.lock`
```
    "nixpkgs": {
      "locked": {
        "lastModified": 1680213900,
        "narHash": "sha256-cIDr5WZIj3EkKyCgj/6j3HBH4Jj1W296z7HTcWj1aMA=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "e3652e0735fbec227f342712f180f4f21f0594f2",
        "type": "github"
      },
      "original": {
        "owner": "NixOS",
        "ref": "nixos-unstable",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```

### Notify maintainers
@sersorrel @witchof0x20

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.0, NixOS, 23.05 (Stoat)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Let me know if there are any other details I can pull to help figure this out.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/229476
