From: "selkie-diligent" <selkie-diligent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: arm-trusted-firmware: fails to build
Date: Fri, 06 Jan 2023 23:29:03 +0000
Message-ID: <209392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209392
X-GitHub-Login: selkie-diligent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build *nix build 'github:NixOS/nixpkgs/nixos-22.11#armTrustedFirmwareTools'*
2. or *nix build 'github:NixOS/nixpkgs/nixos-unstable#armTrustedFirmwareTools'*

### Build log
```
$ nix build 'github:NixOS/nixpkgs/nixos-22.11#armTrustedFirmwareTools'
error: builder for '/nix/store/8ab6jyqvy2pzji0vz31jrqaqca19ldhv-arm-trusted-firmware-2.7.drv' failed with exit code 1;
       last 10 log lines:
       >   HOSTCC  src/tbbr/tbb_cert.c
       >   HOSTCC  src/tbbr/tbb_ext.c
       >   HOSTCC  src/tbbr/tbb_key.c
       >   HOSTLD  cert_create
       >
       > Built tools/cert_create/cert_create successfully
       >
       > make: Nothing to be done for 'sptool'.
       > installing
       > cp: cannot stat 'tools/sptool/sptool': No such file or directory
       For full logs, run 'nix log /nix/store/8ab6jyqvy2pzji0vz31jrqaqca19ldhv-arm-trusted-firmware-2.7.drv'.
```
```
$ nix build 'github:NixOS/nixpkgs/nixos-unstable#armTrustedFirmwareTools'
error: builder for '/nix/store/gvnqcgwrfl0y86637mmi8fxzxf5jwsbf-arm-trusted-firmware-2.7.drv' failed with exit code 1;
       last 10 log lines:
       >   HOSTCC  src/tbbr/tbb_cert.c
       >   HOSTCC  src/tbbr/tbb_ext.c
       >   HOSTCC  src/tbbr/tbb_key.c
       >   HOSTLD  cert_create
       >
       > Built tools/cert_create/cert_create successfully
       >
       > make: Nothing to be done for 'sptool'.
       > installing
       > cp: cannot stat 'tools/sptool/sptool': No such file or directory
       For full logs, run 'nix log /nix/store/gvnqcgwrfl0y86637mmi8fxzxf5jwsbf-arm-trusted-firmware-2.7.drv'.
```

### Additional context
Add any other context about the problem here.

### Notify maintainers
@lopsided98 
### Metadata
```
$ nix flake metadata github:NixOS/nixpkgs/nixos-22.11
Resolved URL:  github:NixOS/nixpkgs/nixos-22.11
Locked URL:    github:NixOS/nixpkgs/e9ade2c8240e00a4784fac282a502efff2786bdc
...
```
```
$ nix flake metadata github:NixOS/nixpkgs/nixos-unstable
Resolved URL:  github:NixOS/nixpkgs/nixos-unstable
Locked URL:    github:NixOS/nixpkgs/9813adc7f7c0edd738c6bdd8431439688bb0cb3d
...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/209392
