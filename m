From: "Avimitin" <Avimitin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: streamLayeredImage fail with tar creation error in GitHub Action
Date: Mon, 28 Aug 2023 15:49:44 +0000
Message-ID: <251995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251995
X-GitHub-Login: Avimitin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I try to build docker image using streamLayeredImage on GitHub Action, I found that the build process exit when it try to unpack proc file by tar:
```text
error: builder for '/nix/store/i0mm4h6gjv9rrpxp5gpkf09c5592camg-test-customisation-layer.drv' failed with exit code 2;
       last 10 log lines:
       > tar: ./proc/sys/vm/compact_memory: Cannot open: Permission denied
       > tar: ./proc/sys/vm/drop_caches: Cannot open: Permission denied
       > tar: ./proc/sys/vm/mmap_rnd_bits: Cannot open: Permission denied
       > tar: ./proc/sys/vm/mmap_rnd_compat_bits: Cannot open: Permission denied
       > tar: ./proc/sys/vm/stat_refresh: Cannot open: Permission denied
       > tar: ./proc/sysrq-trigger: Cannot open: Permission denied
       > tar: ./proc/timer_list: Cannot open: Permission denied
       > tar: ./proc/tty/driver: Cannot open: Permission denied
       > tar: ./proc/vmallocinfo: Cannot open: Permission denied
       > tar: Exiting with failure status due to previous errors
       For full logs, run 'nix log /nix/store/i0mm4h6gjv9rrpxp5gpkf09c5592camg-test-customisation-layer.drv'.
```
This seems related to https://github.com/NixOS/nixpkgs/commit/ca072c08a2543b4a7a107ebbfbb03ab23426f6ed.

### Steps To Reproduce
Steps to reproduce the behavior:

1. Use the below GitHub Action step:
```yaml
name: Build Docker Image

on:
  push:
    branches: [ master ]

jobs:
  Build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@master
      - uses: DeterminateSystems/nix-installer-action@main
      - uses: DeterminateSystems/magic-nix-cache-action@main
      - name: Build & Push
        run: nix build --print-out-paths .#test-docker | docker load --quiet
```
2. to build the following derivation
```nix
  packages.test-docker = let
      drv = pkgs.writeShellScriptBin "test-script" ''
        echo "FooBarBaz" > /tmp/test.txt
        sleep 3s
        cat /tmp/test.txt
      '';
    in
  pkgs.dockerTools.streamLayeredImage {
    name = "test";
    tag = "latest";

    fakeRootCommands = ''
      mkdir -p /tmp
    '';
    enableFakechroot = true;

    maxLayers = 50;

    config = {
      cmd = [ "${drv}/bin/test-script" ];
    };
  };
```
You can view the full logging for the above step in this CI run: https://github.com/Avimitin/tg-maid/actions/runs/6001965047/job/16277297302

### Expected behavior

This should create a docker image successfully.

### Additional context

Although in my local machine tar produce the same error, but the image is still built successfully. So I suspect that if there are some different environment setting that can affect the nix derivation build process.

### Notify maintainers

@considerate @roberth

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-1041-azure, Ubuntu, 22.04.3 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/7alf5jz2g45frrd2qfljxab4r7gnxzng-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/251995
