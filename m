From: "chaoticryptidz" <chaoticryptidz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `gradle` for aarch64-linux will not run on via qemu-user
Date: Sun, 17 Sep 2023 23:54:00 +0000
Message-ID: <255780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255780
X-GitHub-Login: chaoticryptidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When running gradle for aarch64-linux on x86_64-linux with qemu-user it immediately crashes with `org.gradle.api.UncheckedIOException: Could not load properties for module 'gradle-build-cache' from /nix/store/9iy553chxc2gb8w2c4di7f2yinpa70i1-gradle-8.3/lib/gradle/lib/gradle-build-cache-8.3.jar`
this makes cross compiling anything that requires gradle impossible
the below can be used for qemu-binfmt
```
{
  pkgs,
  lib,
  ...
}: let
  inherit (lib.modules) mkForce;
in {
  boot.binfmt = {
    emulatedSystems = ["aarch64-linux"];
    registrations.aarch64-linux = {
      interpreter = mkForce "${pkgs.qemu}/bin/qemu-aarch64";
    };
  };
  nix.settings.extra-sandbox-paths = ["/run/binfmt" "${pkgs.qemu}"];
}
```

### Steps To Reproduce
Steps to reproduce the behavior:
Run: `nix run "github:NixOS/nixpkgs?branch=nixos-unstable&rev=f2ea252d23ebc9a5336bf6a61e0644921f64e67c#gradle" --system aarch64-linux -- --help` on any linux with qemu binfmt configured for aarch64-linux

### Expected behavior
gradle to run and output its help message

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/29613512/53dff7c5-fa46-4b27-9b22-30eaa72a4875)
![image](https://github.com/NixOS/nixpkgs/assets/29613512/2d38a9ee-f6f0-40ec-8314-8ba2224b3003)

### Notify maintainers
@lorenzleutgeb 
@liff 

### Metadata
Crashes:
```console
lappy-t495 :: ~ » nix-shell -p nix-info --run "nix-info -m"                                                 1 ↵
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.2, NixOS, 23.11 (Tapir), 23.11.20230914.f2ea252`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/kxz698yrnad9csyrsf6sb842ryarss7b-source`
```
Runs Fine:
```
raspberry :: ~ » nix-shell -p nix-info --run "nix-info -m"                                                130 ↵
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.11 (Tapir), 23.11.20230914.f2ea252`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/kxz698yrnad9csyrsf6sb842ryarss7b-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255780
