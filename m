From: "shadowrylander" <shadowrylander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `hy` with `nix run` and packages which depend on `hy` cannot find `hy` binary
Date: Fri, 07 Oct 2022 21:11:04 +0000
Message-ID: <194988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194988
X-GitHub-Login: shadowrylander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using `nix run` with `hy` and any packages depending on `hy` results in the following error:
```console
error: unable to execute '/nix/store/[hash]-python3.9-hy-1.0a4/bin/hy': No such file or directory
```
However, packages not depending on `hy` work fine, as does running `nix develop` on packages depending on `hy` and entering the `repl` manually.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use the following flake:
```nix
{
    inputs = {
        nixpkgs.url = github:nixos/nixpkgs/nixos-22.05;
        flake-utils.url = github:numtide/flake-utils;
    };
    outputs = inputs@{ self, nixpkgs, flake-utils, ... }: with nixpkgs.lib; with flake-utils.lib; eachDefaultSystem (system: let
        mkApp = name: drv: { type = "app"; program = "${drv}${drv.passthru.exePath or "/bin/${drv.meta.mainprogram or drv.executable or drv.pname or drv.name or name}"}"; };
        pkgs = nixpkgs.legacyPackages.${system};
    in {
        packages = genAttrs [ "hyrule" "addict" ] (ppkg: pkgs.hy.withPackages (ppkgs: toList ppkgs.${ppkg}));
        app = mapAttrs mkApp packages;
        devShell = mapAttrs (n: v: pkgs.mkShell { buildInputs = toList v; }) packages;
    });
}
```
3. Run `nix run ".#hyrule" --show-trace` and `nix run ".#addict" --show-trace`
4. Observe that `hyrule` fails while `addict` succeeds.

### Expected behavior
To be dropped in a `hy repl` with packages depending on `hy`.

### Notify maintainers

@thiagokokada

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/bxda5g1plsd9y3cm2phyab8k3q9n9qnc-nix-info
copying path '/nix/store/bxda5g1plsd9y3cm2phyab8k3q9n9qnc-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.11, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.0pre20220706_f6316b4`
 - channels(shadowrylander): `"j"`
 - channels(root): `"j, nixos-21.11.336282.ed02c2ba038"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194988
