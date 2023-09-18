From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Segmentation fault in update-desktop-database
Date: Mon, 18 Sep 2023 19:25:22 +0000
Message-ID: <255953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255953
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Segmentation fault in `update-desktop-database` in `system-path` while processing application desktop files.

`system-path> /build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 22:    31 Segmentation fault      (core dumped) /nix/store/723nhfsks9yhm1dig5pbldjivglnnj1m-desktop-file-utils-0.26/bin/update-desktop-database $out/share/applications`

### Steps To Reproduce
Build this nixosConfiguration

```
{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = inputs @ {...}: {
    nixosConfigurations.testutil = inputs.nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        (inputs.nixpkgs + "/nixos/modules/profiles/qemu-guest.nix")
        ({pkgs, ...}: {
          fileSystems."/" = {device = "/dev/vda1";};
          boot.loader.systemd-boot.enable = true;

          environment.systemPackages = [
            pkgs.helix # helix includes a desktop application file
          ];
          
          programs.fish.enable = true; # or use fish, which also includes one
        })
      ];
    };
  };
}
```

### Expected behavior
I expect to be able to build the system.

### Additional context
I've bisected the problem to https://github.com/NixOS/nixpkgs/pull/249924

### Notify maintainers

There are no maintainers listed for either `util-linux` or `desktop-file-utils`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255953
