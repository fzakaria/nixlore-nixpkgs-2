From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `systemctl --user` is broken in tests
Date: Fri, 29 Jul 2022 10:59:30 +0000
Message-ID: <183629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183629
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When running `machine.systemctl("start repro.service --wait", user="repro")` in a nixos test, we get this error:
```
machine # Failed to connect to bus: No such file or directory
```
### Steps To Reproduce

This is a small repro:
```
let
  nixpkgs = <nixpkgs>;
  pkgs = import nixpkgs { };
  homeManagerModule = pkgs.home-manager.src + "/nixos/default.nix";
in
pkgs.nixosTest ({ lib, ... }: {
  name = "repro";
  nodes.machine = {
    imports = [
      homeManagerModule
    ];
    users.users.repro = {
      isNormalUser = true;
    };
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      users.repro = {
        systemd.user = {
          startServices = true;
          services = {
            "repro" = {
              Service = {
                ExecStart = "/run/current-system/sw/bin/true";
                Type = "oneshot";
              };
            };
          };
        };
      };
    };
  };
  testScript = ''
    machine.start()
    machine.wait_for_unit("multi-user.target")

    (c, out) = machine.systemctl("start repro.service --wait", user="repro")
    print(out)
    assert c == 0
  '';
})
```
You can use `feedback -- nix-build test.nix --no-out-link` as a feedback loop.

### Expected behavior

A passing test.

### Metadata

From inside the test:
```console
 - system: `0`
 - host os: `Linux 5.15.53, NixOS, 22.05 (Quokka), 22.05pre-git`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `0`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183629
