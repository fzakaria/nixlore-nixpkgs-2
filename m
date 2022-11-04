From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux_xanmod_latest fails evaluation
Date: Fri, 04 Nov 2022 10:30:35 +0000
Message-ID: <199498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199498
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Enable xanmod_latest:
`  boot.kernelPackages = pkgs.linuxPackages_xanmod_latest;
`

### Build log
```
error: The option `settings.X86_AMD_PSTATE.tristate' has conflicting definition values:
       - In `pkgs/os-specific/linux/kernel/common-config.nix': "m"
       - In `structuredExtraConfig': "y"
(use '--show-trace' to show detailed location information)
```
### Additional context
This is probably related to: https://github.com/NixOS/nixpkgs/pull/197295

### Notify maintainers
 @fortuneteller2k @lovesegfault @Atemu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.0.0-xanmod1, NixOS, 22.11 (Raccoon), 22.11.20221031.d40fea9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"nixos"`
 - channels(quantmint): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199498
