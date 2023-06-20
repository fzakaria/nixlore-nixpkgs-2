From: "adrianord" <adrianord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: `vscode-langservers-extracted`
Date: Tue, 20 Jun 2023 14:03:23 +0000
Message-ID: <238763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238763
X-GitHub-Login: adrianord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. use nixos-unstable
2. add nodePackages.vscode-langservers-extracted to home.packages
3. darwin-rebuild build


### Build log

```
building the system configuration...
error: builder for '/nix/store/acd4cb314pd9fqplzqzdf7bsj29qkfkj-vscode-langservers-extracted-4.7.0.drv' failed with exit code 2;
       last 10 log lines:
       > node_modules/read-pkg/node_modules/semver/bin/semver: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/m2a8clkcr8kxalqgqydg0jnlv42p67wi-nodejs-18.16.0/bin/node"
       > rebuilt dependencies successfully
       > patching script interpreter paths in node_modules
       > Finished npmConfigHook
       > updateAutotoolsGnuConfigScriptsPhase
       > configuring
       > no configure script, doing nothing
       > building
       > babel:
       >   --out-dir requires filenames
       For full logs, run 'nix log /nix/store/acd4cb314pd9fqplzqzdf7bsj29qkfkj-vscode-langservers-extracted-4.7.0.drv'.
error: 1 dependencies of derivation '/nix/store/812pi42172wchy87n5z4vzqf9sqsxkmf-home-manager-applications.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dzmgzrmfya322ny89b3l457vqvai1d8f-home-manager-fonts.drv' failed to build
error: 1 dependencies of derivation '/nix/store/phsch0qfadsq466n2fi4y13nzr2fkvsx-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2fmj003aavknw4jp6q1v6c7b0a47y0xx-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1k18g4akq1n528ynn9d111bf1wxprs2a-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/isg0wy33iwll23hz4clclza4gf4l47yk-activation-aordonez.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y199qx29f6v70382271kbkd82ib483cr-darwin-system-23.11.20230617.04af42f+darwin4.8a5af0d.drv' failed to build
```

### Notify maintainers

@Lord-Valen 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 22.5.0, macOS 13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixpkgs"`
 - channels(aordonez): `"darwin"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238763
