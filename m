From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] sgx-sdk: 2.16 -> 2.21
Date: Tue, 12 Sep 2023 23:55:43 +0000
Message-ID: <254845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254845
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

This PR updates the Intel SGX SDK and AESM service packages to the latest upstream release: <https://github.com/intel/linux-sgx/releases/tag/sgx_2.21>.

I've tested everything, up to and including successful remote attestion on an Azure gen2 VM running NixOS with the NixOS `aesmd` service.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

After testing again, the NixOS `aesmd` service appears to work just fine with the `azure-dcap-client`. Ignore the section below (left for posterity):

* NixOS `aesmd`
  * By itself, the existing NixOS `aesmd` service seems to still work for launching enclaves and doing local attestation.
  * However, I couldn't get the existing NixOS `aesmd` service to work with the azure DCAP provider. OTOH a simple service config w/o the dynamic user or sandboxing does work. I'm not super familiar with systemd's sandboxing or how to debug it, so I'll probably stick with what I got for now. I'll include the service config at the end for reference.
```nix
{ pkgs, ... }:
{
  hardware.cpu.intel.sgx.provision.enable = true;
  hardware.cpu.intel.sgx.enableDcapCompat = true;

  users.groups.aesmd = {};
  users.users.aesmd = {
    description = "User for Intel Architectural Enclave Service Manager daemon";
    isSystemUser = true;
    createHome = true;
    group = "aesmd";
    extraGroups = ["sgx" "sgx_prv"];
    home = "/var/opt/aesmd";
  };

  systemd.services.aesmd = let
    storeAesmFolder = "${pkgs.sgx-psw}/aesm";
    quoteProviderLibrary = pkgs.sgx-azure-dcap-client;
  in {
    description = "Intel Architectural Enclave Service Manager";
    wantedBy = ["multi-user.target"];

    after = [
      "auditd.service"
      "network.target"
      "syslog.target"
    ];

    environment = {
      NAME = "aesm_service";
      AESM_PATH = storeAesmFolder;
      LD_LIBRARY_PATH = lib.makeLibraryPath [
        quoteProviderLibrary
        storeAesmFolder
      ];
      AZDCAP_DEBUG_LOG_LEVEL = "INFO";
      AZDCAP_CACHE = config.users.users.aesmd.home;
    };

    serviceConfig = {
      Type = "simple";
      User = "aesmd";
      Group = "aesmd";

      WorkingDirectory = storeAesmFolder;

      ExecStartPre = let
        preStartScript = pkgs.writeShellScript "aesmd-pre-start.sh" ''
          set -eux

          ${pkgs.coreutils}/bin/mkdir -p /var/run/aesmd/
          ${pkgs.coreutils}/bin/chown -R aesmd:aesmd /var/run/aesmd/
          ${pkgs.coreutils}/bin/chmod 0755 /var/run/aesmd/

          ${pkgs.coreutils}/bin/chmod 0755 /var/opt/
        '';
      in
        "+${preStartScript}";

      ExecStart = "${pkgs.sgx-psw}/bin/aesm_service --no-daemon --supported_attestation_types=ECDSA";
      ExecReload = ''+${pkgs.coreutils}/bin/kill -SIGHUP "$MAINPID"'';

      Restart = "on-failure";
      RestartSec = "15s";
    };
  };

  nixpkgs.config.permittedInsecurePackages = [
    "openssl-1.1.1v"
  ];
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/254845
base-commit: 314bdfe62e09313da2f84badc9f1722e6b4d44d4
