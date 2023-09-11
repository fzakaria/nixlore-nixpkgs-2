From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: It's impossible to define imports for default specialization
Date: Mon, 11 Sep 2023 16:05:31 +0000
Message-ID: <254579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254579
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a module which I would like to apply to default specialization only. That module contains other `imports`.


It's not possible to write something like:

```nix
{ lib, config, pkgs, paths, ... }: {
  config = lib.mkMerge [
    # both commented lines will fail
    # (import "${paths.shared}/roles/nvidia.nix")
    # { imports = [ "${paths.shared}/roles/nvidia.nix" ]; }

    (lib.mkIf (config.specialisation != { }) {
      hardware.nvidia = {
        modesetting.enable = true;
      };
    })

  ];
}
```

nor 


```nix
{ lib, config, pkgs, paths, ... }: {
  config =  (lib.mkIf (config.specialisation != { }) {
    # commented line will fail
     # imports = [ "${paths.shared}/roles/nvidia.nix" ];
      hardware.nvidia = {
        modesetting.enable = true;
      };
    })
}
```

There is a dirty workaround which works but does not support nested imports:

```nix
{ lib, config, pkgs, paths, ... }: {
  config = let
    modules = [
      "${paths.shared}/roles/nvidia-proprietary.nix"
      "${paths.shared}/roles/nvidia-disable-nouveau.nix"
    ];
    options = {
      hardware.nvidia = {
        prime = {
          offload.enable = true;
          offload.enableOffloadCmd = true;
        };
        modesetting.enable = true;
      };
    };
  in lib.mkIf (config.specialisation != { })
  (lib.fold lib.recursiveUpdate options (map (p:
    import p {
      pkgs = pkgs;
      config = config;
    }) modules));
}
```

Though this is extremely inconvenient and unobvious.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/254579
