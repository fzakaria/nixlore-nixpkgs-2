From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Top-level kernels missing
Date: Mon, 24 Apr 2023 22:37:24 +0000
Message-ID: <228044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228044
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Some kernels (`pkgs.linuxKernel.kernels.linux_{zen,lqx,…}`) don't exist at the top-level (as `pkgs.linux_zen`, `pkgs.linux_lqx`, …) while others do (`pkgs.linux_latest`, `pkgs.linux_xanmod`, …).
Their corresponding packages (`pkgs.linuxPackages_{zen,lqx,…}`) are present though.

### Steps To Reproduce

1. `nix repl`
2. `:l <nixpkgs>`
3. `linux_` and press tab
4. `linuxPackages_` and press tab

### Notify maintainers

@PedroHLC

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.2.9-zen1, NixOS, 23.05 (Stoat), 23.05.20230408.6f95dd4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.14.1`
 - nixpkgs: `/nix/store/pmyn8x8ilqpbg73c6d3qn8k39djn224c-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228044
